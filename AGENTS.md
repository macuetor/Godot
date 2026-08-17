# AGENTS.md — Godot Engine Batxillerat

## Context

Materials educatius de Godot Engine per a 1r de Batxillerat, Comunitat Valenciana, curs 2026-2027. Llengua: català.

## Estructura

```
Godot Engine/
├── Apunts/                    ← Teoria (markdown)
├── Practiques/                ← 5 pràctiques amb projectes Godot complets
│   ├── Practica_01_El_meu_primer_joc/
│   ├── Practica_02_Moviment_i_fisica/
│   ├── Practica_03_Menus_i_UI/
│   ├── Practica_04_Enemics_i_colisions/
│   └── Practica_05_Puntuacio_i_nivells/
└── Plantilles/                ← Referències ràpides i glossari
```

## Regles de contingut

- TOT el text en **català** (noms de variables, comentaris, instruccions)
- Godot 4.3+, versió Standard (no Mono/.NET)
- GDScript com a llenguatge de programació
- Cada pràctica és un projecte Godot complet i independent
- Cada pràctica té: `README.md` (instruccions), `project.godot`, `scripts/`, `escenes/`
- Els scripts GDScript utilitzen `snake_case` per a variables/funcions
- Els nodes utilitzen `PascalCase`
- Comentar el codi en català, però les paraules clau de GDScript en anglès

## Convencions de fitxers

- Escenes: `escenes/*.tscn`
- Scripts: `scripts/*.gd`
- Sprites: `sprites/` (si n'hi ha)
- README de cada pràctica: objectius, passos, exercicis, avaluació

## Nivell dels alumnes

- Sense experiència prèvia en programació (o mínima)
- Batxillerat: 16-17 anys
- Continguts progressius: interfície → nodes → moviment → UI → enemics → puntuació

## Quan editis materials

1. Mantenir la progressió de dificultat
2. Tots els projectes han de ser importables directament a Godot 4.3+
3. Les pràctiques acumulen conceptes (Practica_5 utilitza conceptes de les anteriors)
4. Incloure sempre: objectius, fitxers del projecte, criteris d'avaluació
5. Els scripts han de ser complets i funcionals, no pseudocodi
