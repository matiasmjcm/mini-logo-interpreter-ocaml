{
  (* On ouvre le module de l'analyseur syntaxique que nous créerons à l'étape 3 *)
  open Logo_parser
  exception Not_recognized
  exception Quit
}

rule read_lexeme = parse
  (* 1. Ignorer les espaces, tabulations et retours à la ligne *)
  | [' ' '\t' '\n' '\r'] { read_lexeme lexbuf }

  (* NOUVEAU : Ignorer les commentaires - EXERCICE 2 *)
  | "--" [^'\n']* { read_lexeme lexbuf }

  (* Quitter le programme *)
  | eof { raise Quit }
  | "#Fin" { raise Quit }

  (* 2. Reconnaître les nombres entiers (positifs et négatifs) *)
  | ['+' '-']? ['0'-'9']+ as n { NBR (int_of_string n) }

  (* 3. Mots-clés de la Tortue et Définitions *)
  | "Def"     { DEF }
  | "Avance"  { AVANCE }
  | "Recule"  { RECULE }
  | "Gauche"  { GAUCHE }
  | "Droite"  { DROITE }
  | "Efface"  { EFFACE }
  | "Dessine" { DESSINE }
  | "Deplace" { DEPLACE }

  (*Ex02 - modification*)
  | "Repete" {REPETE}
  | '[' {CROCHOU}
  | ']' {CROCHFE}
  | '+' { PLUS }
  | '-' { MOINS }
  | '*' { MULT }
  | '/' { DIV }
  | '%' { MOD }
  | '(' { PAROU }
  | ')' { PARFE }

  (*Exo 3*)
  | "Si"    { SI }
  | "Alors" { ALORS }
  | "Sinon" { SINON }
  | "FinSi" { FINSI }
  | '='     { EQ }
  | '>'     { GT }
  | '<'     { LT }

  (* 4. Symboles spéciaux *)
  | ':' { DEUX_POINTS } (* Pour lire la valeur d'une variable, ex : :taille *)
  | '.' { POINT }       (* Point final pour terminer le programme *)
  | ';' { POINT_VIRGULE } (* Pour séparer les instructions*)

  (* 5. Identificateurs de variables
        Doit commencer par une minuscule ou un underscore, suivi de lettres, chiffres ou underscores *)
  | (['a'-'z'] | '_') ['a'-'z' 'A'-'Z' '0'-'9' '_']* as id { IDENT id }

  (* 6. Gestion des erreurs pour les caractères non reconnus *)
  | _ { raise Not_recognized }


