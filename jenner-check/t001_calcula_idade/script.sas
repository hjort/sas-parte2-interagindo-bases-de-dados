/*
 * CALCULA A IDADE DOS CLIENTES
 * Adapted from 711-calcula-idade-clientes.sas for the Jenner compatibility bundle.
 * Original reads alura.cadastro_cliente_v2 (external course libname); this bundle
 * substitutes a small inline sample with the same columns (CPF, Nascimento, CEP)
 * so the script's logic runs unmodified against local data.
 */

/* Checa a base de clientes V2 */
PROC CONTENTS data=cad_cli.cadastro_cliente_v2;
RUN;

/* Calcula a idade do cliente */
DATA cad_cli_idade;
set cad_cli.cadastro_cliente_v2;
*data_nascimento = input(nascimento,YYMMDD10.);
*hoje = mdy(12,1,2017);
*idade = int((hoje-data_nascimento)/365);
*idade1 = intck('YEAR',data_nascimento,hoje);
Idade = intck('YEAR',input(nascimento,YYMMDD10.),mdy(12,1,2017),'c');
*FORMAT data_nascimento DDMMYY10. hoje DDMMYY10.;
*if idade1 ~= idade2;
RUN;

/* Imprime a base */
PROC PRINT data=cad_cli_idade;
RUN;
