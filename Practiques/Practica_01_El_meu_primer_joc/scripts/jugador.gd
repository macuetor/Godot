extends CharacterBody2D

## Velocitat de moviment del jugador en píxels/segon
const VELOCITAT = 300.0

func _physics_process(_delta: float) -> void:
	var direccio = Vector2.ZERO

	# Detectar entrada del teclat amb les fletxes
	if Input.is_action_pressed("ui_right"):
		direccio.x += 1
	if Input.is_action_pressed("ui_left"):
		direccio.x -= 1
	if Input.is_action_pressed("ui_down"):
		direccio.y += 1
	if Input.is_action_pressed("ui_up"):
		direccio.y -= 1

	# Normalitzar el vector perquè la diagonal no sigui més ràpida
	if direccio.length() > 0:
		direccio = direccio.normalized()

	# Aplicar la velocitat i moure el jugador
	velocity = direccio * VELOCITAT
	move_and_slide()
