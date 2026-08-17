# Plantilles de GDScript

## Plantilla de node bàsic

```gdscript
extends Node

## Descripció del node

func _ready() -> void:
    pass

func _process(delta: float) -> void:
    pass
```

## Plantilla de CharacterBody2D

```gdscript
extends CharacterBody2D

## Velocitat de moviment
const VELOCITAT = 300.0

## Força del salt
const FORCA_SALT = -400.0

## Gravitat
const GRAVITAT = 980.0

func _physics_process(delta: float) -> void:
    # Gravitat
    if not is_on_floor():
        velocity.y += GRAVITAT * delta

    # Salt
    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = FORCA_SALT

    # Moviment
    var direccio = Vector2.ZERO
    if Input.is_action_pressed("ui_right"):
        direccio.x += 1
    if Input.is_action_pressed("ui_left"):
        direccio.x -= 1

    if direccio.length() > 0:
        direccio = direccio.normalized()

    velocity.x = direccio.x * VELOCITAT
    move_and_slide()
```

## Plantilla d'Area2D

```gdscript
extends Area2D

## Descripció de l'àrea

func _on_body_entered(body: Node2D) -> void:
    if body.name == "Jugador":
        # Acció quan el jugador entra a l'àrea
        pass
```

## Plantilla de Control (UI)

```gdscript
extends Control

## Descripció del control

func _ready() -> void:
    pass

func _on_boto_pressionat() -> void:
    # Acció del botó
    pass
```

## Plantilla de Singleton/Autoload

```gdscript
extends Node

## Dades globals del joc

var puntuacio: int = 0
var vida: int = 3

func reiniciar() -> void:
    puntuacio = 0
    vida = 3
```
