/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the course's external `alura` libname.
   Same shape as alura.CADASTRO_CLIENTE_V2: CEP, Nascimento (YYMMDD10 birthdate string). */
libname cad_cli "./input";

data cad_cli.cadastro_cliente_v2;
  length CEP $8 Nascimento $10;
  infile datalines dsd truncover;
  input CEP $ Nascimento $;
  datalines;
01310100,1985-03-14
20040020,1990-11-02
30130002,1978-07-23
04538133,2001-01-30
22250040,1965-05-09
86010410,1995-09-17
13083970,1988-12-25
05407002,1972-02-11
90010150,1999-06-06
21941590,1983-08-19
32610000,1974-04-04
81050000,1992-10-12
14020000,2000-02-28
25640000,1968-07-01
02460000,1997-03-22
;
run;
