/*
 * ANALISE DE QUANTOS JOGOS CADA CLIENTE
 * ALUGOU NO QUARTO TRIMESTRE DE 2017
 * Adapted from 761-gera-analises-trimestrais.sas for the Jenner compatibility
 * bundle. Original reads alura.OPERACOES_201710/201711/201712 and
 * alura.cadastro_cliente_v3 (external course libnames); this bundle substitutes
 * small inline monthly samples with the same columns so the PROC SQL UNION ALL,
 * the DATA step stack/split, and the %cruza_clientes_jogos macro (defined and
 * called 3x in the original) all run unmodified.
 */

/* Analise das bases de operacoes */

PROC CONTENTS data=cad_cli.OPERACOES_201710 VARNUM;
RUN;
PROC CONTENTS data=cad_cli.OPERACOES_201711 VARNUM;
RUN;
PROC CONTENTS data=cad_cli.OPERACOES_201712 VARNUM;
RUN;

/* Empilhar as bases do quarto trimestre de 2017 */

PROC SQL;
	create table operacoes_2017T4 as
	select *
	from cad_cli.OPERACOES_201710
	union all
	select *
	from cad_cli.OPERACOES_201711
	union all
	select *
	from cad_cli.OPERACOES_201712
;
QUIT;


DATA operacoes_2017T4;
set	cad_cli.OPERACOES_201710
	cad_cli.OPERACOES_201711
	cad_cli.OPERACOES_201712;
RUN;

/* Gera a base com o resultado consolidado
 do quarto trimestre de 2017 */

PROC SQL;
	create table CADASTRO_CLIENTE_JOGOS_2017T4 as
	select a.*,
		b.Total_contratos_2017T4,
		b.Contratos_validos_2017T4
	from cad_cli.cadastro_cliente_v3 as A
	left join (
		select CPF,
			count(*) as Total_contratos_2017T4,
			sum(CASE WHEN DATA_RETORNO-DATA_RETIRADA > 30
					or CUSTO_REPARO > 0
				THEN 0
				ELSE 1
				END) as Contratos_validos_2017T4
		from operacoes_2017T4
		group by CPF
		) as B
	on input(substr(a.CPF,1,11),COMMAX11.0) = b.CPF
;
QUIT;

PROC PRINT data=CADASTRO_CLIENTE_JOGOS_2017T4;
RUN;

/* Analisar a quantidade de jogos dos clientes
 em cada um dos meses do quarto trimestre 2017 */

PROC SQL;
	create table operacoes_2017T4_consolidada as
	select SAFRA, CPF,
		count(*) as Total_contratos_2017T4,
		sum(CASE WHEN DATA_RETORNO-DATA_RETIRADA > 30
				or CUSTO_REPARO > 0
			THEN 0
			ELSE 1
			END) as Contratos_validos_2017T4
	from operacoes_2017T4
	group by 1, 2
;
QUIT;


/* Separar cada mes da base de operacoes consolidada */

DATA operacoes_201710_consolidada
	operacoes_201711_consolidada
	operacoes_201712_consolidada;
set operacoes_2017T4_consolidada;
IF SAFRA = 201710 THEN OUTPUT operacoes_201710_consolidada;ELSE
IF SAFRA = 201711 THEN OUTPUT operacoes_201711_consolidada;ELSE
IF SAFRA = 201712 THEN OUTPUT operacoes_201712_consolidada;
RUN;

/* Cruzamento da base de clientes com as operacoes de 2017 */

%MACRO cruza_clientes_jogos (safra);

PROC SQL;
	create table CADASTRO_CLIENTE_JOGOS_&safra as
	select a.*,
		b.Total_contratos_2017T4 as Total_contratos_&safra,
		b.Contratos_validos_2017T4 as Contratos_validos_&safra
	from cad_cli.cadastro_cliente_v3 as A
	left join operacoes_&safra._consolidada as B
	on input(substr(a.CPF,1,11),COMMAX11.0) = b.CPF
;
QUIT;

%MEND cruza_clientes_jogos;

%CRUZA_CLIENTES_JOGOS(201710);
%CRUZA_CLIENTES_JOGOS(201711);
%CRUZA_CLIENTES_JOGOS(201712);

PROC PRINT data=CADASTRO_CLIENTE_JOGOS_201710;
RUN;
PROC PRINT data=CADASTRO_CLIENTE_JOGOS_201711;
RUN;
PROC PRINT data=CADASTRO_CLIENTE_JOGOS_201712;
RUN;
