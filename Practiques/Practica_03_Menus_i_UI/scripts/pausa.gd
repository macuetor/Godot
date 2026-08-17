extends Control

## Script del menú de pausa

func _ready() -> void:
	# Amagar el menú de pausa al iniciar
	hide()
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event: InputEvent) -> void:
	# Mostrar/amagar menú de pausa amb ESC
	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			resumir()
		else:
			pausar()

func pausar() -> void:
	show()
	get_tree().paused = true

func resumir() -> void:
	hide()
	get_tree().paused = false

func _on_continuar_pressed() -> void:
	resumir()

func _on_menu_principal_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://escenes/menu_principal.tscn")
