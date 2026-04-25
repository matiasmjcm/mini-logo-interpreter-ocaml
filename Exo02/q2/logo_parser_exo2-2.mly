%{
  (* 1. EN-TÊTE : On ouvre le module de AST pour utiliser ses constructeurs *)
  open Logo_ast
%}

/* 2. DÉCLARATIONS : On définit les tokens que le lexeur va nous envoyer */
/* Tokens qui transportent une valeur */
%token <int> NBR
%token <string> IDENT

/* Tokens simples (mots-clés et symboles) */
%token DEF AVANCE RECULE GAUCHE DROITE EFFACE DESSINE DEPLACE
%token DEUX_POINTS POINT POINT_VIRGULE
%token REPETE
%token CROCHOU
%token CROCHFE

/* On définit le point d'entrée de notre parseur et le type de donnée qu'il renvoie */
%start main
%type <Logo_ast.t_instr> main

%%
/* 3. RÈGLES DE GRAMMAIRE : On construit l'AST */

/* Le programme principal est une instruction suivie d'un point final */
main:
  | instr POINT { $1 }
;

/* Règles pour les expressions mathématiques (Dans l'Exo 1 il n'y a que des entiers et des variables) */
expr:
  | NBR               { Cst $1 }
  | DEUX_POINTS IDENT { Var $2 }
;

/* Règles pour les commandes de la tortue (On relie aux constructeurs en anglais de ton AST) */
cmd:
  | AVANCE expr  { Forward $2 }
  | RECULE expr  { Backward $2 }
  | DROITE expr  { Right $2 }
  | GAUCHE expr  { Left $2 }
  | EFFACE       { Clear }
  | DESSINE      { PenDown }
  | DEPLACE      { PenUp }
;

/* Règles pour les instructions (commandes, définitions et séquences) */
instr:
  | DEF IDENT expr             { Define ($2, $3) }
  | cmd                        { Cmd $1 }
  | instr POINT_VIRGULE instr  { Seq ($1, $3) }
  | REPETE expr CROCHOU instr CROCHFE { Repeat ($2, $4) }
;


