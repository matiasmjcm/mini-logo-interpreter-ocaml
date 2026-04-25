# Mini-interpréteur Logo en OCaml

> **Projet L2 Informatique — ITLP — 2ème année, 2ème semestre**
> Implémentation d'un interpréteur interactif pour un sous-ensemble du langage Logo,
> développé en OCaml avec `ocamllex` et `ocamlyacc`.

**Étudiants :** Matias Castro Mendoza · OUSSAMA BELKADI

---

## Description

L'interpréteur permet de donner des instructions à une tortue virtuelle dans un plan cartésien,
mettant à jour sa position, son orientation et l'état de son crayon.

Le langage supporte : les commentaires (`--`), les boucles (`Repete`), les variables (`Def`),
les opérations arithmétiques entièrement parenthésées, et les conditions (`Si … Alors … Sinon … FinSi`).

La version finale (Exo03) utilise la tortue graphique via le module `Graphics` d'OCaml.

---

## Arborescence du projet

```
Projet/
├── example/                    Fichiers .logo de test
│   ├── Test_exo1_1.logo
│   ├── Test_exo1_2.logo
│   ├── Test_exo2_1.logo
│   ├── Test_exo2_2a.logo
│   ├── Test_exo2_2b.logo
│   ├── Test_exo2_3a.logo
│   ├── Test_exo2_3b.logo
│   └── Test_exo3_1.logo
├── Fichiers_fournis/           Fichiers fournis par l'enseignant (référence)
├── Exo01/                      Exercice 1 — version de base
│   ├── q1/logo_ast_exo1-1.ml
│   ├── q2/logo_lexer_exo1-2.mll
│   ├── q3/logo_parser_exo1-3.mly
│   ├── q4/                     Version intégrée et testée (Exo01 complet)
│   └── logo_ast.ml / logo_lexer.mll / logo_parser.mly / repl_logo.ml / …
├── Exo02/                      Exercice 2 — extensions
│   ├── q1/logo_lexer_exo2-1.mll
│   ├── q2/logo_lexer_exo2-2.mll / logo_parser_exo2-2.mly / logo_ast_exo2-2.ml
│   ├── q3/logo_lexer_exo2-3.mll / logo_parser_exo2-3.mly / logo_ast_exo2-3.ml
│   └── logo_ast.ml / logo_lexer.mll / logo_parser.mly / repl_logo.ml / …
└── Exo03/                      Exercice 3 — version finale avec conditionnelle
    ├── q1/logo_ast.ml
    ├── q2/logo_ast_exo3-2.ml
    ├── q3/logo_ast_exo3_3.ml
    ├── q4/logo_lexer_exo3-4.mll / logo_parser_exo3-4.mly
    └── logo_ast.ml / logo_lexer.mll / logo_parser.mly / repl_logo.ml / …
```

---

## État d'avancement par exercice

### Exercice 1 — La base

| Question | Fichier | État |
|---|---|---|
| 1 — AST + interpréteurs (`interp_expr`, `interp_cmd`, `interp_instr`) | `Exo01/q1/logo_ast_exo1-1.ml` | ✓ |
| 2 — Lexer (entiers, variables, mots-clés, `.`) | `Exo01/q2/logo_lexer_exo1-2.mll` | ✓ |
| 3 — Parser (expressions, commandes, séquences) | `Exo01/q3/logo_parser_exo1-3.mly` | ✓ |
| 4 — Assemblage et génération de l'interpréteur | `Exo01/q4/` | ✓ |
| 5 — Tests sur les programmes fournis | `example/Test_exo1_*.logo` | ✓ |

### Exercice 2 — Les extensions

| Question | Fichier | État |
|---|---|---|
| 1 — Commentaires (`--`) dans le lexer | `Exo02/q1/logo_lexer_exo2-1.mll` | ✓ |
| 2 — Boucle `Repete` (lexer + parser + AST) | `Exo02/q2/logo_*_exo2-2.*` | ✓ |
| 3 — Opérations arithmétiques (lexer + parser + AST) | `Exo02/q3/logo_*_exo2-3.*` | ✓ |

### Exercice 3 — Ajout de la conditionnelle

| Question | Fichier | État |
|---|---|---|
| 1 — Types `t_opcmp` et `t_bexpr` dans l'AST | `Exo03/q1/logo_ast.ml` | ✓ |
| 2 — Fonction `interp_bexpr` | `Exo03/q2/logo_ast_exo3-2.ml` | ✓ |
| 3 — `If` dans `t_instr` + `interp_instr` mis à jour | `Exo03/q3/logo_ast_exo3_3.ml` | ✓ |
| 4 — Lexer + parser avec `Si`/`Alors`/`Sinon`/`FinSi` | `Exo03/q4/logo_*_exo3-4.*` | ✓ |

**Version finale intégrée :** `Exo03/` — tortue graphique activée, tous les exercices inclus.

---

## Fichiers principaux (version finale — Exo03)

| Fichier | Rôle |
|---|---|
| `env.ml` | Gestion de l'environnement des variables |
| `geometry.ml` | Calculs géométriques (déplacements, angles) |
| `turtle.ml` | Logique de la tortue (version non graphique) |
| `turtle_graphic.ml` | Version graphique (module `Graphics` d'OCaml) |
| `logo_ast.ml` | AST complet + `interp_expr`, `interp_bexpr`, `interp_instr` |
| `logo_lexer.mll` | Spécification OCamllex — version finale complète |
| `logo_parser.mly` | Spécification OCamlyacc — version finale complète |
| `repl_logo.ml` | Boucle REPL interactive |
| `Makefile` | Compilation avec la tortue graphique |

---

## Compilation & Exécution

**Pré-requis :** OCaml, `ocamllex`, `ocamlyacc`, bibliothèque `graphics`.

```bash
# Se placer dans le dossier de l'exercice voulu
cd Exo03

# Compiler
make

# Lancer l'interpréteur en mode interactif
./repl_logo
```

L'invite `:>` apparaît — la tortue est prête à recevoir des instructions.
Chaque programme se termine par un point `.`  Pour quitter : fin de fichier (`Ctrl+D`) ou `#Fin`.

### Exécuter un fichier .logo

```bash
# Méthode 1 — exécution simple (le programme se ferme à la fin du fichier)
./repl_logo < ../example/Test_exo2_3b.logo

# Méthode 2 — le programme reste ouvert après le fichier (pour voir le dessin)
(cat ../example/Test_exo2_3b.logo; cat) | ./repl_logo
```

La méthode 2 enchaîne le contenu du fichier puis laisse `cat` lire depuis le clavier,
ce qui empêche l'EOF d'atteindre le REPL — la fenêtre graphique reste donc visible.

---

## Syntaxe du langage

- **Fin de programme :** toute séquence d'instructions se termine par un point `.`
- **Séparation :** les instructions sont séparées par des points-virgules `;`
- **Commentaires :** toute ligne commençant par `--` est ignorée jusqu'à la fin de ligne
- **Entiers :** positifs et négatifs (`42`, `-7`, `+19`)

### Variables

```
Def taille 100        -- définition
:taille               -- accès à la valeur
(:taille + 10)        -- arithmétique (totalement parenthésée)
```

Opérateurs : `+`, `-`, `*`, `/`, `%`

### Commandes tortue

```
Avance <expr>   -- avance
Recule <expr>   -- recule
Gauche <expr>   -- tourne à gauche (degrés)
Droite <expr>   -- tourne à droite (degrés)
Dessine         -- baisse le crayon (laisse une trace)
Deplace         -- lève le crayon (sans trace)
Efface          -- efface la fenêtre et réinitialise la tortue
```

### Boucle & Condition

```
Repete <expr> [ ... instructions ... ]

Si (<expr> = <expr>) Alors <instr> Sinon <instr> FinSi
Si (<expr> > <expr>) Alors <instr> Sinon <instr> FinSi
Si (<expr> < <expr>) Alors <instr> Sinon <instr> FinSi
```

---

## Exemples

### Exemple 1 — Maison avec variables et boucles

```
Efface ;
Avance 150 ; Gauche 90 ; Avance 200 ; Dessine ;
Def taille 100 ;
Repete 4 [Avance :taille ; Droite 90] ;
Deplace ; Avance :taille ; Droite 90 ; Dessine ;
Repete 3 [Avance :taille ; Gauche 120] .
```

### Exemple 2 — Spirale

```
Efface ;
Avance 200 ; Gauche 90 ; Avance 220 ; Dessine ;
Def i 1 ;
Repete 100 [Avance (3 * :i) ; Gauche 91 ; Def i (:i + 1)] .
```

### Exemple 3 — Conditionnelle

```
Efface ;
Avance 200 ; Gauche 90 ; Avance 220 ; Dessine ;
Def cotes 10 ;
Si (:cotes > 2) Alors
  Repete :cotes [Avance 60 ; Droite (360 / :cotes)]
Sinon
  Avance 60
FinSi .
```
