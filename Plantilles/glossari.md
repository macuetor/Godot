# Glossari de Termes de Godot

## Conceptes bàsics

| Terme | Definició |
|-------|-----------|
| **Node** | Element individual amb una funció específica (sprite, cos, llum...) |
| **Escena** | Arbre de nodes que formen un element del joc (jugador, nivell, menú) |
| **Script** | Fitxer `.gd` amb la lògica de programació |
| **Viewport** | Zona de visualització del joc |
| **Inspector** | Panell per modificar propietats dels nodes |
| **Projecte** | Carpeta que conté tots els fitxers del joc |

## Nodes importants

| Node | Funció |
|------|--------|
| **Node2D** | Node base per a 2D |
| **CharacterBody2D** | Cos que es mou i col·lisiona (jugador, enemics) |
| **StaticBody2D** | Cos estàtic (terra, parets) |
| **RigidBody2D** | Cos amb física completa (caixes, pilotes) |
| **Area2D** | Àrea per detectar col·lisions |
| **Sprite2D** | Mostra una imatge |
| **CollisionShape2D** | Forma de col·lisió |
| **Timer** | Temporitzador |
| **Camera2D** | Càmera de seguiment |
| **AudioStreamPlayer** | Reprodueix àudio |
| **Label** | Text en pantalla |
| **Button** | Botó interactiu |
| **Control** | Node base per a UI |

## Propietats importants

| Propietat | Descripció |
|-----------|------------|
| **position** | Posició del node |
| **rotation** | Rotació en radians |
| **scale** | Escala del node |
| **visible** | Si és visible o no |
| **z_index** | Ordre de dibuix (major = devant) |
| **modulate** | Color modulador |

## Funcions importants

| Funció | Descripció |
|--------|------------|
| `_ready()` | Quan el node entra a l'arbre |
| `_process(delta)` | Cada frame |
| `_physics_process(delta)` | Cada pas de física |
| `move_and_slide()` | Moure un CharacterBody amb col·lisions |
| `queue_free()` | Eliminar un node |
| `get_node()` | Obtenir un node fill |
| `add_child()` | Afegir un node fill |
| `emit_signal()` | Emitir una senyal |

## Fitxers

| Extensió | Descripció |
|----------|------------|
| `.tscn` | Escena (text) |
| `.gd` | Script GDScript |
| `.tres` | Recurs (text) |
| `.import` | Fitxer d'importació automàtica |
| `.cfg` | Configuració |

## Accions de teclat per defecte

| Acció | Tecla |
|-------|-------|
| `ui_accept` | Enter / Espai |
| `ui_cancel` | Escape |
| `ui_left` | Fletxa esquerra |
| `ui_right` | Fletxa dreta |
| `ui_up` | Fletxa amunt |
| `ui_down` | Fletxa avall |
