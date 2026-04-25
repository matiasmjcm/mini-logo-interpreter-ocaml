(***************************************)
(*                                     *)
(*  Syntaxe abstraite pour un langage  *)
(*  "à la Logo"                        *)
(*                                     *)
(***************************************)

open Env
;;

open Turtle

(* Decommenter si tortue graphique *)
(*
open Turtle_graphic
;;
*)

(*--------------------------------------------*)
(* type pour représenter l'état de la mémoire *)
(* La mémoire est l'ensemble des liaisons     *)
(* (variable, valeur) et une tartue           *)
(*--------------------------------------------*)
type t_state =
  Env.t_env * Turtle.t_turtle
;;

(*---------------------------------------------*)
(* types pour représenter la syntaxe abstraite *)
(* du langage                                  *)
(*---------------------------------------------*)

(*--------------------------------------------------------------*)
(* Le type pour la syntaxe abstraite des expressions            *)
(* Pour le moment, il n'y a que les constantes et les variables *)
(*--------------------------------------------------------------*)
type t_expr =
  | Cst of int
  | Var of t_ident
;;

(*--------------------------------------------------------------*)
(* Le type pour la syntaxe abstraite des commandes de la tortue *)
(*--------------------------------------------------------------*)
type t_cmd =
  | Forward of t_expr
  | Backward of t_expr
  | Right of t_expr
  | Left of t_expr
  | PenUp
  | PenDown
  | Clear
;;

(*-------------------------------------------------------------------*)
(* Le type pour la syntaxe abstraite des instructions du langage     *)
(* Pour le moment, il y a la définition de la valeur d'une variable, *)
(* une commande pour la tartue et une suite d'instructions           *)
(*-------------------------------------------------------------------*)
type t_instr =
  | Define of t_ident * t_expr
  | Cmd of t_cmd
  | Seq of t_instr * t_instr
;;

(*------------------------------------------------------------------------*)
(* Fonctions d'interprétation                                             *)
(*------------------------------------------------------------------------*)

(*------------------------------------------------*)
(* Interprétation d'une expression                *)
(*   @param env : environnement qui contient les  *)
(*                valeurs des variables           *)
(*   @param e   : l'expression à interpéter       *)
(*                                                *)
(*   @return    : valeur de l'expression          *)
(*------------------------------------------------*)
let rec interp_expr (env : t_env) (e : t_expr) : int =
(* écrivez ici votre fonction d'interprétation d'une expression *)
  match e with
    | Cst n -> n
    | Var v -> Env.value_of v env (*Cherche la valeur de la variable dans la memoire env*)
;;

(*-----------------------------------------------------*)
(* Interprétation d'une commande                       *)
(*   @param c   : la commande à interpéter             *)
(*   @param s   : un état composé d'un environnement   *) 
(*                et de la tortue courante             *)
(*                                                     *)
(*   @return    : la nouvelle tortue après l'exécution *)
(*                de la commande                       *)
(*-----------------------------------------------------*)
let interp_cmd (c : t_cmd) (s : t_state) : t_turtle =
(* écrivez ici votre fonction d'interprétation d'une commande *)
  let (env, turtle) = s in (*On separe l-etat en memoire et tortue*)
  match c with
    | Forward e -> Turtle.move_fwd turtle (interp_expr env e)
    | Backward e -> Turtle.move_bacj turtle (interp_expr env e)
    | Right e -> Turtle.turn_right turtle (interp_expr env e)
    | Left e -> Turtle.turn_left turtle (interp_expr env e)
    | PenUp -> Turtle.nodraw turtle
    | PenDown -> Turtle.draw turtle
    | Clear -> Turtle.init ()
;;


(*-----------------------------------------------------*)
(* Interprétation d'une instruction                    *)
(*   @param c   : l'instruction à interpéter           *)
(*   @param s   : un état composé d'un environnement   *) 
(*                et de la tortue courante             *)
(*                                                     *)
(*   @return    : le nouvel état après l'exécution     *)
(*                de l'instruction                     *)
(*-----------------------------------------------------*)
let rec interp_instr (i : t_instr) (s : t_state) : t_state =
(* écrivez ici votre fonction d'interprétation d'une instruction *)
(* Separamos el estado actual en sus dos componentes: memoria y tortuga *)
  let (env, turtle) = s in 
  
  match i with
  | Define (v, e) -> 
      (* 1. Calculamos el valor de la expresión matemática *)
      let val_e = interp_expr env e in
      (* 2. Guardamos la nueva variable en la memoria usando el módulo Env *)
      let new_env = Env.add_binding env v val_e in
      (* 3. Devolvemos el nuevo estado (la memoria cambió, la tortuga se queda igual) *)
      (new_env, turtle)

  | Cmd c ->
      (* 1. Le decimos a la tortuga que ejecute el comando usando la función anterior *)
      let new_turtle = interp_cmd c s in
      (* 2. Devolvemos el nuevo estado (la memoria se queda igual, la tortuga cambió) *)
      (env, new_turtle)

  | Seq (i1, i2) ->
      (* 1. Ejecutamos la primera instrucción y guardamos cómo quedó el estado (s1) *)
      let s1 = interp_instr i1 s in
      (* 2. Ejecutamos la segunda instrucción usando el estado actualizado s1 *)
      interp_instr i2 s1
;;


