extends Control

## Script del menú principal

func _on_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenes/joc.tscn")

func _on_opcions_pressed() -> void:
	# Pendents d'implementar
	print("Opcions:的功能 encara no implementada")

func _on_sortir_pressed() -> void:
	get_tree().quit()
