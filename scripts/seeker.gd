extends CharacterBody2D

@onready var navAgent: NavigationAgent2D = $NavigationAgent2D
@export var target: Node2D
@export var my_sprite_texture : Texture2D

@export var RUN_SPEED: float = 220

func _ready() -> void:
	call_deferred("seeker_setup")
	
func seeker_setup() -> void:
	await get_tree().physics_frame
	if target:
		navAgent.target_position = target.global_position

func _physics_process(delta: float) -> void:
	navAgent.target_position = target.global_position
	
	if navAgent.is_navigation_finished():
		return
		
	
	var curPos = global_position
	var nextPos = navAgent.get_next_path_position()
	
	velocity = curPos.direction_to(nextPos).normalized() * RUN_SPEED
	move_and_slide()
