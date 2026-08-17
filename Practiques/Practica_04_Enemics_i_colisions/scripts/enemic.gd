extends CharacterBody2D

## Velocitat de moviment de l'enemic
const VELOCITAT = 100.0

## Direcció actual de l'enemic (1 = dreta, -1 = esquerra)
var direccio = 1

func _ready() -> void:
	# Iniciar direcció aleatòria
	if randi() % 2 == 0:
		direccio = -1
		$Sprite2D.flip_h = true

func _physics_process(delta: float) -> void:
	# Aplicar gravitat
	if not is_on_floor():
		velocity.y += 980 * delta

	# Moure's horitzontalment
	velocity.x = direccio * VELOCITAT
	move_and_slide()

	# Canviar de direcció en tocar una paret
	if is_on_wall():
		direccio *= -1
		$Sprite2D.flip_h = direccio > 0
