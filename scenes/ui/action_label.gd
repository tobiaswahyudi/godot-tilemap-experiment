@tool
extends Control
class_name ActionLabel

# Not expected to change after game start.
@export_group("Display")
@export var sprite: Sprite2D
@export var antialiased: bool = false

@export_group("Runtime")
@export var total: float = 100:
	set(value):
		total = value
		queue_redraw()
		
@export var current: float = 30.0:
	set(value):
		current = value
		queue_redraw()
	
