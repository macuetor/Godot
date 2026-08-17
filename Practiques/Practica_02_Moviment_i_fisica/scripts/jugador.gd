extends CharacterBody2D

## Velocitat de moviment horitzontal
const VELOCITAT = 300.0

## Força del salt (negativa perquè cap amunt)
const FORCA_SALT = -400.0

## Acceleració de gravitat
const GRAVITAT = 980.0

func _physics_process(delta: float) -> void:
	# Aplicar gravitat si el jugador no està al terra
	if not is_on_floor():
		velocity.y += GRAVITAT * delta

	# Salt: només es pot saltar si està al terra
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = FORCA_SALT

	# Moviment horitzontal
	var direccio = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		direccio.x += 1
	if Input.is_action_pressed("ui_left"):
		direccio.x -= 1

	# Normalitzar per evitar moviment diagonal més ràpid
	if direccio.length() > 0:
		direccio = direccio.normalized()

	velocity.x = direccio.x * VELOCITAT

	# Moure el jugador i processar col·lisions
	move_and_slide()
