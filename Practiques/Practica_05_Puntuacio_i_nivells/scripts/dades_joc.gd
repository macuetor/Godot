extends Node

## Script autoload per a dades globals del joc
## Emmagatzema la puntuació, vida i nivell actual

## Puntuació actual del jugador
var puntuacio: int = 0

## Vida actual del jugador
var vida_jugador: int = 3

## Nivell actual
var nivell_actual: int = 1

## Nombre màxim de nivells
var max_nivells: int = 3

## Monedes recollides al nivell actual
var monedes_recollides: int = 0

## Monedes totals al nivell actual
var monedes_totals: int = 0

## Afegir punts a la puntuació
func afegir_punts(punts: int) -> void:
	puntuacio += punts
	print("Punts: ", puntuacio)

## Rebre dany
func rebre_dany() -> void:
	vida_jugador -= 1
	print("Vida: ", vida_jugador)

## Comprovar si el jugador està viu
func esta_viu() -> bool:
	return vida_jugador > 0

## Recollir una moneda
func recollir_moneda() -> void:
	monedes_recollides += 1
	afegir_punts(10)
	print("Monedes: ", monedes_recollides, "/", monedes_totals)

## Comprovar si s'han recollit totes les monedes
func totes_monedes_recollides() -> bool:
	return monedes_recollides >= monedes_totals

## Passar al següent nivell
func seguent_nivell() -> bool:
	if nivell_actual < max_nivells:
		nivell_actual += 1
		monedes_recollides = 0
		return true
	return false

## Reiniciar el joc
func reiniciar() -> void:
	puntuacio = 0
	vida_jugador = 3
	nivell_actual = 1
	monedes_recollides = 0
	monedes_totals = 0

## Configurar les monedes totals d'un nivell
func configurar_nivell(monedes: int) -> void:
	monedes_totals = monedes
	monedes_recollides = 0
