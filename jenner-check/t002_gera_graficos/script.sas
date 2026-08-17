/*
 * GERA OS GRAFICOS DA ANALISE NA BASE DE CADASTRO CLIENTE
 * Adapted from 721-gera-graficos-clientes.sas for the Jenner compatibility bundle.
 * Original reads alura.CADASTRO_CLIENTE_V2 (external course libname); this bundle
 * substitutes a small inline sample with the same columns (CEP, Nascimento) so the
 * PROC FORMAT / FREQ / SGPLOT / UNIVARIATE logic runs unmodified against local data.
 */

/*
 * Criamos as variaveis de Estado e Idade
 * na base de cadastro dos clientes
 */

PROC FORMAT;
	VALUE estados_
		low-09 = "Grande SP"
		10-19  = "Interior SP"
		20-28  = "Rio de Janeiro"
		30-39  = "Minas Gerais"
		80-87  = "Parana"
		OTHER  = "Demais Estados";
RUN;

DATA cad_cli.CADASTRO_CLIENTE_V3;
set cad_cli.CADASTRO_CLIENTE_V2;
Estado = put(input(substr(CEP,1,2),best.),estados_.);
Idade = intck('YEAR',input(Nascimento,YYMMDD10.),mdy(12,1,2017),'c');
RUN;

/* Gera uma tabela de frequencias das variaveis de Estado e Idade */
TITLE "Tabela de clientes por estado e idade";
PROC FREQ
	data=cad_cli.cadastro_cliente_v3;
	table Estado Idade;
RUN;

/* Plota o grafico da variavel Estado */
TITLE "Quantidade de clientes por estado";
PROC SGPLOT
	data=cad_cli.cadastro_cliente_v3;
	vbar Estado / fillattrs=(color=green);
	yaxis label="Numero de clientes"
		values=(0 to 35 by 5) grid
		minor minorcount=4;
	*title "Quantidade de clientes por estado";
RUN;
TITLE;

/* Plota o grafico da variavel Idade */
TITLE "Numero de clientes por faixas de idade";
PROC SGPLOT
	data=cad_cli.cadastro_cliente_v3;
	histogram Idade / fillattrs=(color=green);
	yaxis grid minor minorcount=9 label="Numero de clientes";
	xaxis grid minor minorcount=9 label="Idade (anos)";
RUN;
TITLE;

/* Gera uma analise univariada da Idade, junto com um histograma */
PROC UNIVARIATE
	data=cad_cli.cadastro_cliente_v3;
	var Idade;
	histogram;
RUN;
