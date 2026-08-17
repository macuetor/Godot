extends Control

## Script de la pantalla de victòria

@onready var label_punts = $VBoxContainer/LabelPunts

func _ready() -> void:
	# Mostrar la puntuació final
	if label_punts:
		label_punts.text = "Puntuació final: " + str(DadesJoc.puntuacio)

func _on_tornar_a_jugar_pressed() -> void:
	DadesJoc.reiniciar()
	get_tree().change_scene_to_file("res://escenes/nivell_1.tscn")

func _on_menu_principal_pressed() -> void:
	DadesJoc.reiniciar()
	get_tree().change_scene_to_file("res://escenes/menu_principal.tscn")
