# Referència Ràpida de GDScript

## Variables

```gdscript
var vida = 3                    # Variable
const VELOCITAT = 200.0         # Constant
var nom: String = "Jugador"     # Amb tipus
```

## Funcions

```gdscript
func saludar():
    print("Hola!")

func atacar(dany: int) -> bool:
    return dany > 0
```

## Condicionals

```gdscript
if vida > 0:
    print("Viuent")
elif vida == 0:
    print("Crític")
else:
    print("Mort")
```

## Bucles

```gdscript
for i in range(5):
    print(i)

for element in llista:
    print(element)
```

## Arrays

```gdscript
var armes = ["Espasa", "Arc"]
armes.append("Bastó")
print(armes[0])
```

## Diccionaris

```gdscript
var jugador = {"nom": "Hero", "vida": 3}
print(jugador["nom"])
```

## Senyals

```gdscript
# Connexió
$Timer.timeout.connect(_on_timer_timeout)

# Definició
func _on_timer_timeout():
    print("Timeout!")
```

## Navegació de nodes

```gdscript
$NomNode                    # Node fill
get_node("NomNode")         # Equivalent
get_node("/root/Main")      # Camí absolut
```

## Funcions de moviment

```gdscript
velocity = Vector2(100, 0)
move_and_slide()

if is_on_floor():
    print("Al terra")
if is_on_wall():
    print("A la paret")
```

## Eliminar nodes

```gdscript
queue_free()    # Elimina al final del frame
```
