# Pràctica 2: Moviment i Física

## Objectius

- Entendre la diferència entre `_process()` i `_physics_process()`
- Aplicar gravitat i salt
- Crear plataformes i terreny
- Utilitzar `CharacterBody2D` amb col·lisions
- Treballar amb `StaticBody2D` per a objectes estàtics

## Descripció del joc

Crearem un joc de plataformes senzill on el jugador pot moure's d'esquerra a dreta i saltar sobre plataformes. El joc inclourà gravitat, salt i col·lisions amb el terra.

## Passos a seguir

### Pas 1: Crear el projecte

1. Crea un nou projecte anomenat `Practica_02_Moviment_i_fisica`
2. Configura la finestra a 800x600 amb `canvas_items` stretch mode

### Pas 2: Crear l'escena del jugador

El jugador serà un `CharacterBody2D` amb:
- `Sprite2D` (visual)
- `CollisionShape2D` (col·lisió)

### Pas 3: Script del jugador amb gravitat i salt

```gdscript
extends CharacterBody2D

const VELOCITAT = 300.0
const FORCA_SALT = -400.0
const GRAVITAT = 980.0

func _physics_process(delta: float) -> void:
    # Aplicar gravitat
    if not is_on_floor():
        velocity.y += GRAVITAT * delta

    # Salt
    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = FORCA_SALT

    # Moviment horitzontal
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

### Pas 4: Crear el terra i plataformes

1. Crea un `StaticBody2D` per al terra
2. Afegeix un `CollisionShape2D` amb un rectangle gran i ample
3. Crea plataformes addicionals amb la mateixa estructura

### Pas 5: Configurar les col·lisions

1. Selecciona el `CollisionShape2D` del jugador
2. A l'Inspector, busca `Collision` → `Layer`
3. Assegura't que jugador i terra estan a la mateixa capa de col·lisió

### Exercicis ampliació

1. **Doble salt**: permet al jugador saltar una segona vegada a l'aire
2. **Moviment a l'aire**: permet moure's mentre es salta
3. **Plataformes mòbils**: crea plataformes que es mouen
4. **Partícules de salt**: afegeix efectes visuals al saltar
5. **So de salt**: reprodueix un so quan el jugador salta

## Fitxers del projecte

- `project.godot` — Configuració del projecte
- `escenes/jugador.tscn` — Escena del jugador
- `scripts/jugador.gd` — Script del jugador
- `escenes/terra.tscn` — Escena del terra
- `escenes/main.tscn` — Escena principal

## Conceptes evaluats

| Criteri | Puntuació |
|---------|-----------|
| El jugador cau amb gravitat | 2 punts |
| El jugador salta correctament | 2 punts |
| Les col·lisions funcionen | 2 punts |
| El terra i plataformes estan ben creades | 2 punts |
| Ampliacions fetes (mínim 2) | 2 punts |
| **Total** | **10 punts** |

## Recursos addicionals

- [Tutorial de plataformes de Godot](https://docs.godotengine.org/es/stable/tutorials/2d/2d_platformer.html)
- [Documentació de CharacterBody2D](https://docs.godotengine.org/es/stable/classes/class_characterbody2d.html)
