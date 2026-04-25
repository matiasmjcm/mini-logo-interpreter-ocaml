{
  (* On ouvre le module de l'analyseur syntaxique que nous créerons à l'étape 3 *)
  open Logo_parser
  exception Not_recognized
  exception Quit
}

rule read_lexeme = parse
  (* Ignorer les espaces, tabulations et retours à la ligne  *)
  | [' ' '\t' '\n' '\r'] { read_lexeme lexbuf }
  
  (* Quitter le programme *)
  | eof { raise Quit }
  | "#Fin" { raise Quit }
  
  (* Nombres entiers (positifs ou négatifs) *)
  | ['+' '-']? ['0'-'9']+ as n { NBR (int_of_string n) }
  
  (* Mots-clés *)
  | "Def"     { DEF }
  | "Avance"  { AVANCE }
  | "Recule"  { RECULE }
  | "Gauche"  { GAUCHE }
  | "Droite"  { DROITE }
  | "Efface"  { EFFACE }
  | "Dessine" { DESSINE }
  | "Deplace" { DEPLACE }
  
  (* Symboles spéciaux *)
  | ':' { DEUX_POINTS }
  | '.' { POINT }
  | ';' { POINT_VIRGULE }
  
  (* Identifiants de variables (commencent par une minuscule ou un underscore) *)
  | (['a'-'z'] | '_') ['a'-'z' 'A'-'Z' '0'-'9' '_']* as id { IDENT id }
  
  (* Capturer tout autre cas comme une erreur *)
  | _ { raise Not_recognized }