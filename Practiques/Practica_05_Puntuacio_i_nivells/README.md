# Pràctica 5: Sistema de Puntuació i Nivells

## Objectius

- Implementar un sistema de puntuació persistent
- Crear múltiples nivells
- Utilitzar autoloads per a dades globals
- Gestionar el pas entre nivells
- Mostrar informació en pantalla (HUD)

## Descripció del joc

Crearem un joc complet amb:
1. **Sistema de puntuació** que es manté entre nivells
2. **Múltiples nivells** amb dificultat creixent
3. **HUD** que mostra puntuació, vida i nivell actual
4. **Condicions de victòria** per passar de nivell

## Passos a seguir

### Pas 1: Crear un autoload per a dades globals

Un **autoload** és un node que carrega automàticament quan s'inicia el joc. Serveix per emmagatzemar dades que persisteixen entre escenes.

1. **Projecte → Configuració del projecte → Autoload**
2. Afegeix un script anomenat `dades_joc.gd`:
```gdscript
extends Node

var puntuacio: int = 0
var vida_jugador: int = 3
var nivell_actual: int = 1
var max_nivells: int = 3

func afegir_punts(punts: int) -> void:
    puntuacio += punts

func reiniciar() -> void:
    puntuacio = 0
    vida_jugador = 3
    nivell_actual = 1

func seguent_nivell() -> bool:
    if nivell_actual < max_nivells:
        nivell_actual += 1
        return true
    return false
```

### Pas 2: Crear el HUD

El HUD és una escena que es sobreposa al joc:

```
CanvasLayer (arrel)
├── Label (Puntuació)
├── Label (Vida)
├── Label (Nivell)
```

### Pas 3: Script del HUD

```gdscript
extends CanvasLayer

@onready var label_punts = $LabelPunts
@onready var label_vida = $LabelVida
@onready var label_nivell = $LabelNivell

func _process(_delta):
    label_punts.text = "Punts: " + str(DadesJoc.puntuacio)
    label_vida.text = "Vida: " + str(DadesJoc.vida_jugador)
    label_nivell.text = "Nivell: " + str(DadesJoc.nivell_actual)
```

### Pas 4: Crear múltiples nivells

Cada nivell és una escena diferent:
- `nivell_1.tscn`: fàcil (pocs enemics, moltes monedes)
- `nivell_2.tscn`: mitjà (més enemics)
- `nivell_3.tscn`: difícil (molts enemics, pocs objectes)

### Pas 5: Lògica de pas de nivell

Quan el jugador recull totes les monedes d'un nivell:

```gdscript
func _on_totes_monedes_recollides():
    if DadesJoc.seguent_nivell():
        get_tree().change_scene_to_file("res://escenes/nivell_" + str(DadesJoc.nivell_actual) + ".tscn")
    else:
        # Joc completat!
        get_tree().change_scene_to_file("res://escenes/victoria.tscn")
```

### Exercicis ampliacions

1. **Desament de rècords**: guarda les millors puntuacions en un fitxer
2. **Temporitzador**: afegeix un temps límit per completar cada nivell
3. **Vides extra**: sistema de vides extra amb ítems
4. **Dificultat dinàmica**: augmenta la dificultat segons la puntuació

## Fitxers del projecte

- `project.godot`
- `scripts/dades_joc.gd` (autoload)
- `escenes/hud.tscn`
- `escenes/nivell_1.tscn`
- `escenes/nivell_2.tscn`
- `escenes/nivell_3.tscn`
- `escenes/victoria.tscn`

## Conceptes evaluats

| Criteri | Puntuació |
|---------|-----------|
| L'autoload funciona correctament | 2 punts |
| El HUD mostra puntuació, vida i nivell | 2 punts |
| La puntuació persisteix entre nivells | 2 punts |
| Hi ha almenys 3 nivells | 2 punts |
| El joc té condició de victòria | 1 punt |
| Ampliacions (mínim 1) | 1 punt |
| **Total** | **10 punts** |

## Recursos addicionals

- [Documentació d'Autoload](https://docs.godotengine.org/es/stable/tutorials/scripting/singletons_autoload.html)
- [Tutorial de HUD](https://docs.godotengine.org/es/stable/tutorials/ui/index.html)
