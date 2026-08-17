# Unitat 1: Introducció a Godot Engine

## 1.1 Què és Godot Engine?

Godot Engine és un **motor de videojocs de codi obert** (GNU GPL) que permet crear jocs 2D i 3D. A diferència d'altres motors (Unity, Unreal), Godot:

- És **totalment gratuït** sense cap cost ocult
- No cobra comissions per vendes
- Utilitza un llenguatge propi: **GDScript** (similar a Python)
- Té una comunitat activa i documentació en múltiples idiomes
- Funciona en Windows, Linux i macOS

### Versions

- **Godot 3.x**: versió madura, encara utilitzada en projectes en curs
- **Godot 4.x**: versió actual (recomanada), amb millores significatives en rendiment i funcionalitats

> **Nota:** Utilitzarem Godot 4.3 o superior en tot el curs.

## 1.2 Descàrrega i instal·lació

1. Accedeix a [https://godotengine.org](https://godotengine.org)
2. Fes clic a **Download** → selecciona la teva plataforma
3. Descarrega la versió **Standard** (no Mono/.NET)
4. Descomprimeix l'arxiu en una carpeta d'elecció
5. Executa `Godot_v4.x-stable.exe` (no cal instal·lació)

## 1.3 La interfície de Godot

Quan obres Godot per primera vegada, veus el **Project Manager**. Un cop crees o obres un projecte, la interfície es divideix en diverses àrees:

### El Project Manager

- **Llista de projectes**: projectes creats anteriorment
- **Importar**: obrir un projecte existent
- **Nou projecte**: crear un projecte nou
- **Configuració**: paràmetres globals de Godot

### L'editor principal

```
┌─────────────────────────────────────────────────────┐
│  Barra de ferramentes (Play, Pause, Stop...)        │
├──────────┬──────────────────────┬───────────────────┤
│          │                      │                   │
│  Panel   │  Escena / Script     │  Inspector        │
│  de      │  (viewport/editor)   │  (propietats del  │
│  Scena   │                      │   node seleccionat)│
│  (nodes) │                      │                   │
│          │                      │  Navegador         │
│          │                      │  (fitxers)         │
│          │                      │                   │
├──────────┴──────────────────────┴───────────────────┤
│  Sortida (Output) / Depurador (Debugger)            │
└─────────────────────────────────────────────────────┘
```

### Àrees principals

| Àrea | Funció |
|------|--------|
| **Panel de l'escena** | Mostra l'arbre de nodes de l'escena actual (jerarquia) |
| **Inspector** | Propietats del node seleccionat |
| **Navegador** | Gestió de fitxers del projecte (resorses) |
| **Viewport** | Zona de treball visual (editar escenes, posar objectes) |
| **Script** | Editor de codi GDScript |
| **Output / Debugger** | Missatges de consola i errors |

## 1.4 Conceptes bàsics

### El projecte

Un **projecte** de Godot és una carpeta que conté:

- `project.godot`: fitxer de configuració principal del projecte
- Carpetes per organitzar els recursos (escenes, scripts, imatges, sons...)
- `default_env.tres` o `WorldEnvironment`: entorn per defecte

### Nodes

Tot en Godot és un **node**. Un node és un element individual que té una funció específica:

- **Node2D**: element base per a jocs 2D
- **Sprite2D**: mostra una imatge
- **CharacterBody2D**: cos que es pot moure i col·lisionar
- **Area2D**: àrea per detectar entrades o col·lisions
- **CollisionShape2D**: forma de col·lisió d'un node
- **Timer**: temporitzador
- **Label**: text en pantalla
- Etc.

### Escenes

Una **escena** és un arbre de nodes. És com un "plànol" o "plantilla" d'un element del joc:

- Un jugador pot ser una escena amb un `CharacterBody2D`, un `Sprite2D` i un `CollisionShape2D`
- Un enemic pot ser una altra escena
- Un menú pot ser una escena

> **Concepte clau:** Les escenes es poden **compondre**. Pots posar escenes dins d'altres escenes. Això permet reutilitzar components.

### Els scripts (GDScript)

Un **script** és un fitxer `.gd` que conté la lògica del joc. GDScript és similar a Python:

```gdscript
extends CharacterBody2D

func _ready():
    print("El jugador ha aparegut!")

func _process(delta):
    # Codi que s'executa cada frame
    pass
```

## 1.5 Flux de treball bàsic

1. **Crear un projecte nou** des del Project Manager
2. **Crear una escena** amb els nodes necessaris
3. **Afegir scripts** als nodes per programar el comportament
4. **Provar el joc** amb el botó Play (▶)
5. **Iterar**: modificar, provar, millorar

## 1.6 Diferència entre _ready() i _process()

| Funció | Quan s'executa | Ús típic |
|--------|----------------|----------|
| `_ready()` | Quan el node entra a l'arbre d'escena (un cop) | Inicialització, buscar altres nodes |
| `_process(delta)` | Cada frame | Moviment, actualitzacions visuals |
| `_physics_process(delta)` | Cada pas de física (fixe) | Moviment físic, col·lisions |

**`delta`** és el temps transcorregut entre frames (en segons). Utilitzar-lo assegura que el joc va igual de ràpid independentment dels FPS.

## 1.7 El panell de Scena vs. l'Inspector

- **Panell de Scena**: on veus i organitzes els nodes (l'arbre)
- **Inspector**: on modifiques les propietats del node seleccionat

Per afegir un node:
1. Clic dret al panell de Scena → Afegir node
2. Busca el tipus de node que necessites
3. Fes clic a "Afegir"

## 1.7 El sistema de fitxers

Godot utilitza un sistema de recursos propi:

| Extensió | Descripció |
|----------|------------|
| `.tscn` | Escena (text) |
| `.scn` | Escena (binari) |
| `.gd` | Script GDScript |
| `.tres` | Recurs personalitzat (text) |
| `.tres` / `.res` | Recurs (text/binari) |
| `.import` | Fitxer d'importació generat automàticament |

> **Important:** Quan copies un projecte, copia tota la carpeta. Godot necessita tots els fitxers `.import`.

---

**Següent unitat:** [Nodes, escenes i arbres d'escena →](../Practiques/Practica_01_El_meu_primer_joc/README.md)
