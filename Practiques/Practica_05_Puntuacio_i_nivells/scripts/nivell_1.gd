extends Node2D

## Script del Nivell 1 - Fàcil
## Pocs enemics, moltes monedes

@onready var jugador = $Jugador

func _ready() -> void:
	# Configurar el nivell
	DadesJoc.configurar_nivell(5)  # 5 monedes

	# Connectar senyal del jugador
	if jugador and jugador.has_signal("mort"):
		jugador.mort.connect(_on_jugador_mort)

func _process(_delta: float) -> void:
	# Comprovar si el jugador ha caigut
	if jugador and jugador.position.y > 700:
		_on_jugador_mort()

	# Comprovar si totes les monedes s'han recollit
	if DadesJoc.totes_monedes_recollides():
		_on_totes_monedes()

func _on_jugador_mort() -> void:
	DadesJoc.reiniciar()
	get_tree().change_scene_to_file("res://escenes/game_over.tscn")

func _on_totes_monedes() -> void:
	if DadesJoc.seguent_nivell():
		get_tree().change_scene_to_file("res://escenes/nivell_" + str(DadesJoc.nivell_actual) + ".tscn")
	else:
		get_tree().change_scene_to_file("res://escenes/victoria.tscn")
