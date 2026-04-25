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
open Turtle_graphic
;;


(* Fonction d'itération *)
let rec iterate n f a =
  if n > 0 then iterate (n - 1) f (f a) else a
;;

(*--------------------------------------------*)
(* type pour représenter l'état de la mémoire *)
(* La mémoire est l'ensemble des liaisons     *)
(* (variable, valeur) et une tartue           *)
(*--------------------------------------------*)
type t_state =
  Env.t_env * Turtle.t_turtle
;;

(*--------------------------------------------*)
(* type pour représenter l'op arith *)
(*--------------------------------------------*)
type op_bin = Plus | Moins | Mult | Div | Mod ;;

(*--------------------------------------------*)
(* type pour représenter l'op comp *)
(*--------------------------------------------*)
type t_opcmp = Eq | Gt | Lt   (* Equal (=), Greater than (>), Less than (<) *)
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
  | Opbin of op_bin * t_expr * t_expr (*Exo02-q3 : Opération arithmétique*)
;;

(*Le type pour la syntaxe abstraite des expressions bool - EX 3*)
type t_bexpr = 
  | Cmp of t_opcmp * t_expr * t_expr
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
  | Repeat of t_expr * t_instr (* Boucle *)
  | If of t_bexpr * t_instr * t_instr   (* La conditionnelle *)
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
    | Opbin (op, e1, e2) ->
        let n1 = interp_expr env e1 in
        let n2 = interp_expr env e2 in
        (match op with
          | Plus -> n1 + n2
          | Moins -> n1 - n2
          | Mult -> n1 * n2
          | Div -> n1 / n2
          | Mod -> n1 mod n2)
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
(*let interp_cmd (c : t_cmd) (s : t_state) : t_turtle =
(* écrivez ici votre fonction d'interprétation d'une commande *)
  let (env, turtle) = s in (*On separe l-etat en memoire et tortue*)
  match c with
    | Forward e -> Turtle.move_fwd turtle (interp_expr env e)
    | Backward e -> Turtle.move_bck turtle (interp_expr env e)
    | Right e -> Turtle.turn_right turtle (interp_expr env e)
    | Left e -> Turtle.turn_left turtle (interp_expr env e)
    | PenUp -> Turtle.nodraw turtle
    | PenDown -> Turtle.draw turtle
    | Clear -> Turtle.init ()
;;*)

(*graphics*)
let interp_cmd (c : t_cmd) (s : t_state) : t_turtle =
(* écrivez ici votre fonction d'interprétation d'une commande *)
  let (env, turtle) = s in (*On separe l-etat en memoire et tortue*)
  match c with
    | Forward e -> move_fwd turtle (interp_expr env e)
    | Backward e -> move_bck turtle (interp_expr env e)
    | Right e -> turn_right turtle (interp_expr env e)
    | Left e -> turn_left turtle (interp_expr env e)
    | PenUp -> nodraw turtle
    | PenDown -> draw turtle
    | Clear -> init ()
;;

(*-----------------------------------------------------*)
(* Interprétation d'une expression booléenne (condition)*)
(*   @param env : environnement qui contient les        *)
(*                valeurs des variables                 *)
(*   @param b   : l'expression booléenne à interpréter  *)
(*                                                      *)
(*   @return    : la valeur booléenne (true ou false)   *)
(*                de la condition                       *)
(*-----------------------------------------------------*)
let interp_bexpr (env : t_env) (b : t_bexpr) : bool =
  match b with
  | Cmp (op, e1, e2) ->
      let v1 = interp_expr env e1 in
      let v2 = interp_expr env e2 in
      (match op with
       | Eq -> v1 = v2
       | Gt -> v1 > v2
       | Lt -> v1 < v2)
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
(* On sépare l'état actuel en ses deux composantes : mémoire et tortue *)
  let (env, turtle) = s in

  match i with
  | Define (v, e) ->
      (* 1. On calcule la valeur de l'expression mathématique *)
      let val_e = interp_expr env e in
      (* 2. On enregistre la nouvelle variable dans la mémoire en utilisant le module Env *)
      let new_env = Env.add_binding env v val_e in
      (* 3. On renvoie le nouvel état (la mémoire a changé, la tortue reste identique) *)
      (new_env, turtle)

  | Cmd c ->
      (* 1. On demande à la tortue d'exécuter la commande en utilisant la fonction précédente *)
      let new_turtle = interp_cmd c s in
      (* 2. On renvoie le nouvel état (la mémoire reste identique, la tortue a changé) *)
      (env, new_turtle)

  | Seq (i1, i2) ->
      (* 1. On exécute la première instruction et on enregistre l'état obtenu (s1) *)
      let s1 = interp_instr i1 s in
      (* 2. On exécute la seconde instruction en utilisant l'état mis à jour s1 *)
      interp_instr i2 s1

  | Repeat (e, instr) ->
      let n = interp_expr env e in
      iterate n (interp_instr instr) s

  (*Ex 3*)
  | If (cond, instr1, instr2) ->
      if interp_bexpr env cond then
        interp_instr instr1 s
      else
        interp_instr instr2 s
;;


