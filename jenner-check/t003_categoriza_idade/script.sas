/*
 * CLASSIFICACAO DA VARIAVEL DE IDADE
 * Adapted from 731-categoriza-variavel-idade.sas for the Jenner compatibility bundle.
 * Original reads alura.cadastro_cliente_v3 (external course libname, itself built by
 * 721-gera-graficos-clientes.sas); this bundle substitutes a small inline sample with
 * an Idade column so the PROC RANK / SORT / SUMMARY / SQL logic runs unmodified.
 */

/* Cria uma variavel que classifica a Idade em 5 faixas */

PROC RANK
	data=cad_cli.cadastro_cliente_v3
	out=base_ranks
	groups=5;
	var Idade;
	ranks Faixa_Idade;
RUN;

PROC FREQ
	data=base_ranks;
	table Faixa_Idade;
RUN;

/* Ordena a base com os ranks */

PROC SORT
	data=base_ranks;
	by Faixa_idade;
RUN;

/* Sumariza a base pelas faixas de idade usando o SUMMARY */

PROC SUMMARY
	data=base_ranks;
	var Idade;
	by Faixa_Idade;
	output out=base_faixas_idade
		(drop=_TYPE_ _FREQ_)
		N=Quantidade
		MIN=Minimo
		MAX=Maximo;
RUN;

/* Sumariza a base pelas faixas de idade usando o SQL */

PROC SQL;
	create table cad_cli.FAIXAS_IDADE as
	select Faixa_Idade label="Faixas de Idade",
		count(*) as Quantidade label="Quantidade de clientes",
		min(Idade) as Minimo label="Minimo da Idade na faixa",
		max(Idade) as Maximo label="Maximo da Idade na faixa"
	from base_ranks
	group by Faixa_Idade
;
QUIT;

PROC PRINT data=base_faixas_idade;
RUN;
PROC PRINT data=cad_cli.FAIXAS_IDADE;
RUN;
