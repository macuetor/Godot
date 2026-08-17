extends Area2D

## Script de la moneda
## Es recull quan el jugador la toca

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Jugador":
		# Afegir puntuació (connectar amb el sistema de puntuació)
		print("Moneda recollida!")
		queue_free()
