/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the course's external `alura` libname.
   Same shape as alura.cadastro_cliente_v2: CPF, Nascimento (YYMMDD10 birthdate string), CEP. */
libname cad_cli "./input";

data cad_cli.cadastro_cliente_v2;
  length CPF $11 Nascimento $10 CEP $8;
  infile datalines dsd truncover;
  input CPF $ Nascimento $ CEP $;
  datalines;
12345678901,1985-03-14,01310-100
23456789012,1990-11-02,20040-020
34567890123,1978-07-23,30130-002
45678901234,2001-01-30,04538-133
56789012345,1965-05-09,22250-040
67890123456,1995-09-17,86010-410
78901234567,1988-12-25,13083-970
89012345678,1972-02-11,05407-002
90123456789,1999-06-06,90010-150
01234567890,1983-08-19,21941-590
;
run;
