/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the course's external `alura` libname.
   Same shape as alura.cadastro_cliente_v3 (CPF, char) and alura.OPERACOES_2017MM
   (CPF numeric, SAFRA, DATA_RETIRADA/DATA_RETORNO as SAS dates, CUSTO_REPARO)
   as read by this script. */
libname cad_cli "./input";

data cad_cli.cadastro_cliente_v3;
  length CPF $11 Nome $20;
  infile datalines dsd truncover;
  input CPF $ Nome $;
  datalines;
12345678901,Ana Souza
23456789012,Bruno Lima
34567890123,Carla Nunes
;
run;

data cad_cli.operacoes_201710;
  length CPF 8 SAFRA 8 DATA_RETIRADA DATA_RETORNO CUSTO_REPARO 8;
  format DATA_RETIRADA DATA_RETORNO date9.;
  input CPF SAFRA DATA_RETIRADA :date9. DATA_RETORNO :date9. CUSTO_REPARO;
  datalines;
12345678901 201710 01OCT2017 05OCT2017 0
23456789012 201710 03OCT2017 20OCT2017 0
34567890123 201710 10OCT2017 12OCT2017 15
;
run;

data cad_cli.operacoes_201711;
  length CPF 8 SAFRA 8 DATA_RETIRADA DATA_RETORNO CUSTO_REPARO 8;
  format DATA_RETIRADA DATA_RETORNO date9.;
  input CPF SAFRA DATA_RETIRADA :date9. DATA_RETORNO :date9. CUSTO_REPARO;
  datalines;
12345678901 201711 02NOV2017 04NOV2017 0
34567890123 201711 15NOV2017 18NOV2017 0
;
run;

data cad_cli.operacoes_201712;
  length CPF 8 SAFRA 8 DATA_RETIRADA DATA_RETORNO CUSTO_REPARO 8;
  format DATA_RETIRADA DATA_RETORNO date9.;
  input CPF SAFRA DATA_RETIRADA :date9. DATA_RETORNO :date9. CUSTO_REPARO;
  datalines;
23456789012 201712 05DEC2017 07DEC2017 0
34567890123 201712 20DEC2017 22DEC2017 0
;
run;
