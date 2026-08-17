/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the course's external `alura` libname.
   Same shape as alura.cadastro_cliente_v3 as used here: just the Idade column. */
libname cad_cli "./input";

data cad_cli.cadastro_cliente_v3;
  input Idade;
  datalines;
16
17
18
20
22
25
27
29
32
34
39
43
45
49
52
;
run;
