extends Node2D

## Script principal del joc
## Gestiona la lògica del joc i les condicions de game over

@onready var jugador = $Jugador

func _ready() -> void:
	# Connectar senyal del jugador si existeix
	if jugador and jugador.has_signal("mort"):
		jugador.mort.connect(_on_jugador_mort)

func _process(_delta: float) -> void:
	# Comprovar si el jugador ha caigut fora de la pantalla
	if jugador and jugador.position.y > 700:
		_on_jugador_mort()

func _on_jugador_mort() -> void:
	get_tree().change_scene_to_file("res://escenes/game_over.tscn")
