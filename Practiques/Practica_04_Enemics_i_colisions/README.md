# Pràctica 4: Enemics i Col·lisions

## Objectius

- Crear enemics amb comportament autònom
- Utilitzar `Area2D` per detectar col·lisions
- Implementar sistema de vida i dany
- Treballar amb senyals per a esdeveniments
- Crear objectes recollibles (monedes, power-ups)

## Descripció del joc

Crearem un joc de plataformes amb enemics que es mouen de forma autònoma. El jugador pot saltar sobre els enemics per eliminar-los o rebre dany si toca un enemic per costat. També hi haurà monedes recollibles.

## Passos a seguir

### Pas 1: Crear l'enemic

L'enemic serà un `CharacterBody2D` que es mou d'esquerra a dreta entre dos punts:

```gdscript
extends CharacterBody2D

const VELOCITAT = 100.0
var direccio = 1  # 1 = dreta, -1 = esquerra

func _ready():
    # Iniciar moviment aleatori
    if randi() % 2 == 0:
        direccio = -1

func _physics_process(delta):
    # Aplicar gravitat
    if not is_on_floor():
        velocity.y += 980 * delta

    # Moure's horitzontalment
    velocity.x = direccio * VELOCITAT
    move_and_slide()

    # Canviar de direcció a parets
    if is_on_wall():
        direccio *= -1
        $Sprite2D.flip_h = direccio > 0
```

### Pas 2: Crear l'àrea de col·lisió de l'enemic

Afegeix un `Area2D` fill al node de l'enemic amb un `CollisionShape2D`. Aquest àrea detectarà quan el jugador toqui l'enemic.

### Pas 3: Sistema de vida del jugador

Modifica el jugador per tenir vida:

```gdscript
var vida = 3
var es_invulnerable = false

func rebre_dany():
    if es_invulnerable:
        return
    vida -= 1
    es_invulnerable = true
    # Efecte de parpelleig
    await crear_efecte_parpeleig()
    es_invulnerable = false
    if vida <= 0:
        morir()
```

### Pas 4: Crear monedes

Les monedes seran `Area2D` que desapareixen quan el jugador les toca:

```gdscript
extends Area2D

func _on_body_entered(body):
    if body.name == "Jugador":
        # Afegir puntuació
        queue_free()
```

### Pas 5: Connexió de senyals

1. Connecta la senyal `body_entered` de l'`Area2D` de l'enemic al script del jugador
2. Connecta la senyal `body_entered` de les monedes al seu propi script

### Exercicis ampliacions

1. **Diferents tipus d'enemics**: enemic que vola, enemic que dispara
2. **Animacions d'enemics**: fes que els enemics canviin d'aspecte
3. **Efectes de partícules**: quan un enemic mor o una moneda es recull
4. ** Sons**: efectes de so per saltar, recollir monedes, rebre dany

## Fitxers del projecte

- `project.godot`
- `escenes/jugador.tscn`
- `escenes/enemic.tscn`
- `escenes/moneda.tscn`
- `escenes/main.tscn`
- `scripts/jugador.gd`
- `scripts/enemic.gd`
- `scripts/moneda.gd`

## Conceptes evaluats

| Criteri | Puntuació |
|---------|-----------|
| L'enemic es mou de forma autònoma | 2 punts |
| El jugador rep dany correctament | 2 punts |
| Les col·lisions funcionen (enemic-jugador) | 2 punts |
| Les monedes es recullen | 2 punts |
| El sistema de vida funciona | 1 punt |
| Ampliacions (mínim 1) | 1 punt |
| **Total** | **10 punts** |

## Recursos addicionals

- [Documentació d'Area2D](https://docs.godotengine.org/es/stable/classes/class_area2d.html)
- [Tutorial de col·lisions](https://docs.godotengine.org/es/stable/tutorials/physics/physics_introduction.html)
