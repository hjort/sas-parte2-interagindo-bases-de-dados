/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the course's external `alura` libname.
   Same shape as alura.cadastro_cliente_v3 (CPF) and alura.operacoes_201709 (CPF, one
   row per rental) as read by this script. */
libname cad_cli "./input";

data cad_cli.cadastro_cliente_v3;
  length CPF $11 Nome $20;
  infile datalines dsd truncover;
  input CPF $ Nome $;
  datalines;
12345678901,Ana Souza
23456789012,Bruno Lima
34567890123,Carla Nunes
45678901234,Diego Alves
56789012345,Elisa Rocha
;
run;

data cad_cli.operacoes_201709;
  length CPF 8 Jogo $20;
  infile datalines dsd truncover;
  input CPF Jogo $;
  datalines;
12345678901,FIFA 17
12345678901,Zelda
23456789012,Mario Kart
34567890123,Minecraft
34567890123,Portal 2
34567890123,Tetris
;
run;
