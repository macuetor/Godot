# Pràctica 3: Menús i Interfície d'Usuari

## Objectius

- Crear menús amb botons, títols i opcions
- Utilitzar nodes de UI (`Control`, `Button`, `Label`, `VBoxContainer`)
- Canviar d'escenes des de menús
- Treballar amb fonts i estils de text
- Crear un menú principal, un menú de pausa i una pantalla de game over

## Descripció del joc

Crearem un joc complet amb:
1. **Menú principal** amb opcions: Jugar, Opcions, Sortir
2. **Joc** amb el jugador de les pràctiques anteriors
3. **Menú de pausa** (ESC)
4. **Pantalla de Game Over** quan el jugador cau fora de la pantalla

## Passos a seguir

### Pas 1: Crear el menú principal

Crea una nova escena `menu_principal.tscn` amb:

```
Control (arrel)
├── ColorRect (fons)
├── VBoxContainer (centre)
│   ├── Label (títol)
│   ├── Button (Jugar)
│   ├── Button (Opcions)
│   └── Button (Sortir)
```

### Pas 2: Script del menú principal

```gdscript
extends Control

func _on_jugar_pressed():
    get_tree().change_scene_to_file("res://escenes/joc.tscn")

func _on_opcions_pressed():
    print("Opcions (pendent)")

func _on_sortir_pressed():
    get_tree().quit()
```

### Pas 3: Crear el joc

Utilitza el projecte de la Pràctica 2 com a base. Afegeix:
- Una condició de game over quan el jugador caigui per sota de y=700
- Una senyal que emeti quan el jugador mori

### Pas 4: Pantalla de Game Over

Crea una escena `game_over.tscn` amb:
- Text "GAME OVER"
- Botó "Tornar a jugar"
- Botó "Menú principal"

### Pas 5: Menú de pausa

Crea una escena `pausa.tscn` que aparegui amb ESC:
- Continuar
- Tornar al menú

### Exercicis ampliació

1. **Pantalla d'opcions**: permet ajustar el volum (simulat)
2. **Millors puntuacions**: desa i mostra les millors puntuacions
3. **Transicions**: afegeix efectes de transició entre escenes
4. **Música de fons**: afegeix música al menú i al joc

## Fitxers del projecte

- `project.godot`
- `escenes/menu_principal.tscn`
- `escenes/joc.tscn`
- `escenes/game_over.tscn`
- `escenes/pausa.tscn`
- `scripts/menu_principal.gd`
- `scripts/joc.gd`
- `scripts/game_over.gd`
- `scripts/pausa.gd`

## Conceptes evaluats

| Criteri | Puntuació |
|---------|-----------|
| El menú principal funciona correctament | 2 punts |
| El joc s'inicia des del menú | 1 punt |
| El menú de pausa funciona (ESC) | 2 punts |
| La pantalla de Game Over apareix | 2 punts |
| Els botons tenen feedback visual | 1 punt |
| Ampliacions fetes (mínim 1) | 2 punts |
| **Total** | **10 punts** |

## Recursos addicionals

- [Tutorial de UI de Godot](https://docs.godotengine.org/es/stable/tutorials/ui/index.html)
- [Documentació de Control](https://docs.godotengine.org/es/stable/classes/class_control.html)
