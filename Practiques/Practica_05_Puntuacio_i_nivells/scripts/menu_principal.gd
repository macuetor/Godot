extends Control

## Script del menú principal

func _on_jugar_pressed() -> void:
	DadesJoc.reiniciar()
	get_tree().change_scene_to_file("res://escenes/nivell_1.tscn")

func _on_sortir_pressed() -> void:
	get_tree().quit()
