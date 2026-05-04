extends Sprite2D

#@onready var sprite: Sprite2D = $Sprite2D
#@onready var animation: AnimationPlayer = sprite.get_node("AnimationPlayer")
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var my_parent = $".."

var lastAnimation = ""

func _physics_process(delta: float) -> void:
	if my_parent.velocity:
		if my_parent.velocity.x > 0.0:
			lastAnimation = "Walk_Right"
		elif my_parent.velocity.x < 0.0:
			lastAnimation = "Walk_Left"
		animation.play(lastAnimation, -1.0, 2.0, false)
	else:
		animation.stop()
