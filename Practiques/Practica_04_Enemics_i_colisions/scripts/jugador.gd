extends CharacterBody2D

## Velocitat de moviment del jugador
const VELOCITAT = 300.0

## Força del salt
const FORCA_SALT = -400.0

## Gravitat
const GRAVITAT = 980.0

## Vida actual del jugador
var vida = 3

## Si el jugador és invulnerable després de rebre dany
var es_invulnerable = false

## Senyal que s'emet quan el jugador mor
signal mort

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

## Funció per rebre dany
func rebre_dany() -> void:
	if es_invulnerable:
		return

	vida -= 1
	print("Vida restant: ", vida)

	# Activar invulnerabilitat temporal
	es_invulnerable = true
	await crear_efecte_parpeleig()
	es_invulnerable = false

	if vida <= 0:
		morir()

## Funció per crear efecte de parpelleig
func crear_efecte_parpeleig() -> void:
	for i in range(6):
		$Sprite2D.visible = not $Sprite2D.visible
		await get_tree().create_timer(0.15).timeout
	$Sprite2D.visible = true

## Funció quan el jugador mor
func morir() -> void:
	print("El jugador ha mort!")
	mort.emit()
	queue_free()

## Funció per afegir vida (power-up)
func afegir_vida() -> void:
	vida += 1
	print("Vida afegida! Vida actual: ", vida)
