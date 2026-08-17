extends CanvasLayer

## Script del HUD (Interfície d'Usuari en Joc)
## Mostra puntuació, vida i nivell actual

@onready var label_punts = $LabelPunts
@onready var label_vida = $LabelVida
@onready var label_nivell = $LabelNivell
@onready var label_monedes = $LabelMonedes

func _process(_delta: float) -> void:
	# Actualitzar el HUD amb les dades globals
	if label_punts:
		label_punts.text = "Punts: " + str(DadesJoc.puntuacio)
	if label_vida:
		label_vida.text = "Vida: " + str(DadesJoc.vida_jugador)
	if label_nivell:
		label_nivell.text = "Nivell: " + str(DadesJoc.nivell_actual)
	if label_monedes:
		label_monedes.text = "Monedes: " + str(DadesJoc.monedes_recollides) + "/" + str(DadesJoc.monedes_totals)
