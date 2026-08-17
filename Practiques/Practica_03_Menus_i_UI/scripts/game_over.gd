extends Control

## Script de la pantalla de Game Over

func _on_tornar_a_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenes/joc.tscn")

func _on_menu_principal_pressed() -> void:
	get_tree().change_scene_to_file("res://escenes/menu_principal.tscn")
