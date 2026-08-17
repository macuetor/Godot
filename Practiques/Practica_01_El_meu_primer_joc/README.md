# Pràctica 1: El meu primer joc

## Objectius

- Crear un projecte de Godot des de zero
- Entendre l'estructura d'una escena amb nodes
- Utilitzar `_ready()` i `_process(delta)`
- Treballar amb sprites i moviment bàsic
- Gestionar l'entrada de teclat

## Descripció del joc

Crearem un joc senzill on un jugador (un quadrat de color) es mou per la pantalla amb les fletxes del teclat. L'objectiu és moure's per l'àrea de joc sense sortir-se'n.

## Passos a seguir

### Pas 1: Crear el projecte

1. Obre Godot i crea un **Nou projecte**
2. Nomena'l `Practica_01_El_meu_primer_joc`
3. Selecciona la carpeta de la pràctica com a ubicació
4. Fes clic a **Crea i edita**

### Pas 2: Configurar la mida de la finestra

1. Ana a **Projecte → Configuració del projecte**
2. A **Display → Window**, establishir:
   - `Viewport Width`: 800
   - `Viewport Height`: 600
   - `Stretch Mode`: `canvas_items`

### Pas 3: Crear l'escena del jugador

1. **Fitxer → Nova escena**
2. Afegeix un node **CharacterBody2D** com a arrel
3. Anomena'l `Jugador`
4. Afegeix un fill **Sprite2D** (per veure el jugador)
5. Afegeix un fill **CollisionShape2D** (per a les col·lisions)

### Pas 4: Configurar el jugador

Al node `Jugador` (CharacterBody2D):
- Propietats: deixa els valors per defecte

Al node `Sprite2D`:
- Crea un **New RectangleShape2D** a `Texture`
- O utilitza un color/texture simple

Al node `CollisionShape2D`:
- Crea un **New RectangleShape2D** com a shape
- Ajusta la mida a 32x32 píxels

### Pas 5: Afegir el script del jugador

Crea un nou script `jugador.gd` i adjunta'l al node `Jugador`:

```gdscript
extends CharacterBody2D

const VELOCITAT = 300.0

func _physics_process(delta):
    var direccio = Vector2.ZERO

    # Detectar entrada del teclat
    if Input.is_action_pressed("ui_right"):
        direccio.x += 1
    if Input.is_action_pressed("ui_left"):
        direccio.x -= 1
    if Input.is_action_pressed("ui_down"):
        direccio.y += 1
    if Input.is_action_pressed("ui_up"):
        direccio.y -= 1

    # Normalitzar perquè la diagonal no sigui més ràpida
    if direccio.length() > 0:
        direccio = direccio.normalized()

    # Moure el jugador
    velocity = direccio * VELOCITAT
    move_and_slide()
```

### Pas 6: Provar el joc

Fes clic al botó **Play** (▶) o premeu **F5**.

### Exercicis ampliació

1. **Canvia el color del jugador**: modifica el Sprite2D amb un `CanvasItemMaterial` o utilitza un `ColorRect`
2. **Afegeix límits**: que el jugador no pugui sortir de la pantalla
3. **Afegeix animació de moviment**: fes que el jugador canvi de color o tamany al moure's
4. **Afegeix un fons**: posa un `ColorRect` com a fons de l'escena

## Fitxers del projecte

- `project.godot` — Configuració del projecte
- `escenes/jugador.tscn` — Escena del jugador
- `scripts/jugador.gd` — Script del jugador
- `escenes/main.tscn` — Escena principal (nivell)

## Conceptes evaluats

| Criteri | Puntuació |
|---------|-----------|
| El projecte s'obre i es executa correctament | 2 punts |
| El jugador es mou amb les fletxes | 3 punts |
| El moviment és fluid i proporcional | 2 punts |
| Codi organitzat i comentat | 1 punt |
| Ampliacions fetes (mínim 1) | 2 punts |
| **Total** | **10 punts** |

## Recursos addicionals

- [Documentació de CharacterBody2D](https://docs.godotengine.org/es/stable/classes/class_characterbody2d.html)
- [Tutorial de moviment de Godot](https://docs.godotengine.org/es/stable/tutorials/first/your_first_2d_game.html)
