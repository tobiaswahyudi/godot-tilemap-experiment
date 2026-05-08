@tool
extends Control
class_name CircularProgress


# Not expected to change after game start.
@export_group("Display")
@export var radius: float = 20.0
@export var weight: float = 8.0
@export var color: Color = Color.LAWN_GREEN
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
	

func _ready() -> void:
	#var pos = radius + (weight / 2)
	#var circleCenter = Vector2(pos, pos)
	sprite.centered = true
	#sprite.position = circleCenter

func _draw() -> void:
	if total < 0.001 || current < 0.001:
		# No point
		sprite.visible = false
		return
	#var pos = radius + (weight / 2)
	#var circleCenter = Vector2(pos, pos)
	sprite.visible = true
	var progress = current / total
	var segments = max(6, floor(32 * progress))
	
	
	
	draw_arc(
		Vector2(0, 0),
		radius,
		0.0,
		progress * TAU,
		segments,
		color,
		weight,
		antialiased
	)
	
