# Unitat 2: GDScript — El llenguatge de programació de Godot

## 2.1 Què és GDScript?

GDScript és el llenguatge de programació integrat de Godot. És:
- **Dinàmicament tipat** (no cal declarar el tipus de les variables)
- **Similar a Python** (indentació, sintaxi senzilla)
- **Optimitzat per a videojocs**

## 2.2 Estructura bàsica d'un script

```gdscript
extends Node  # El node pare del qual hereta

# Variables
var vida = 3
var velocitat = 200.0
var nom_jugador = "Hero"

# Constant
const MAX_VIDA = 5

# Funció que s'executa quan el node està llest
func _ready():
    print("Jugador creat!")
    vida = MAX_VIDA

# Funció que s'executa cada frame
func _process(delta):
    pass

# Funció personalitzada
func rebre_dany(d quantitat):
    vida -= quantitat
    if vida <= 0:
        morir()

func morir():
    print("El jugador ha mort!")
    queue_free()  # Elimina el node
```

## 2.3 Variables i tipus de dades

### Declaració de variables

```gdscript
var nombre = 10          # int
var decimals = 3.14      # float
var text = "Hola"        # String
var activat = true       # bool
var res = null           # Null

# Amb tipus explícit (recomanat)
var vida: int = 3
var velocitat: float = 200.0
var nom: String = "Jugador"

# Constant
const GRAVITAT = 980.0
```

### Arrays (llistes)

```gdscript
var armes = ["Espasa", "Arc", "Bastó"]
var numeros = [1, 2, 3, 4, 5]

print(armes[0])      # "Espasa" (primer element)
print(armes.size())   # 3 (nombre d'elements)
armes.append("Escut") # Afegir element
```

### Diccionaris

```gdscript
var jugador = {
    "nom": "Mario",
    "vida": 3,
    "puntuacio": 0
}

print(jugador["nom"])     # "Mario"
jugador["vida"] = 5       # Modificar valor
```

## 2.4 Condicionals

```gdscript
# if / elif / else
if vida > 0:
    print("Viuent")
elif vida == 0:
    print("Últim alè")
else:
    print("Mort")

# Operadors
# ==  igualtat
# !=  desigualtat
# >   major que
# <   menor que
# >=  major o igual
# <=  menor o igual
# and, or, not (lògics)
```

## 2.5 Bucles

```gdscript
# for
for i in range(5):        # 0, 1, 2, 3, 4
    print(i)

for i in range(1, 6):     # 1, 2, 3, 4, 5
    print(i)

for arma in armes:
    print(arma)

# while
var comptador = 0
while comptador < 3:
    print(comptador)
    comptador += 1
```

## 2.6 Funcions

```gdscript
# Funció senzilla
func saludar():
    print("Hola!")

# Amb paràmetres
func atacar(dany: int, objectiu: String):
    print("Atacant a ", objectiu, " amb ", dany, " de dany")

# Amb valor de retorn
func calcular_dany(base: int, multiplicador: float) -> int:
    return int(base * multiplicador)

# Cridar funcions
saludar()
atacar(10, "Goblin")
var dany_total = calcular_dany(5, 2.5)
```

## 2.7 Senyals

Les **senyals** són el sistema d'esdeveniments de Godot. Un node pot "emitir" una senyal i un altre node pot " escoltar-la":

```gdscript
# En l'escena: un Timer amb una senyal "timeout"
# Connectem la senyal _on_timer_timeout al script

func _on_timer_timeout():
    print("El temporitzador ha acabat!")
```

Per connectar senyals des del codi:

```gdscript
func _ready():
    $Timer.timeout.connect(_on_timer_timeout)
```

## 2.8 El camí als nodes ($)

```gdscript
# $NomNode accedeix a un node fill
$Sprite2D.visible = false

# get_node() és equivalent
get_node("Sprite2D").visible = false

# Camí absolut
get_node("/root/Main/Jugador")
```

## 2.9 Funcions de vida del node

| Funció | Quan s'executa |
|--------|----------------|
| `_init()` | Quan es crea la instància del node |
| `_ready()` | Quan el node entra a l'arbre d'escena |
| `_process(delta)` | Cada frame |
| `_physics_process(delta)` | Cada pas de física |
| `_input(event)` | Quan es detecta un event d'entrada |
| `_enter_tree()` | Quan el node entra a l'arbre |
| `_exit_tree()` | Quan el node surt de l'arbre |

---

**Següent unitat:** [Pràctica 1 — El meu primer joc →](../Practiques/Practica_01_El_meu_primer_joc/README.md)
