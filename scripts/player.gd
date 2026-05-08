extends CharacterBody2D

@export_group("Configuration")
@export var proximityArea: Area2D
@export var playerUi: PlayerUI

@export_group("Movement")
@export var SPEED = 300.0


func _ready() -> void:
	if proximityArea == null:
		push_error("Player's proximity area not defined.")
	# Connect to signals
	proximityArea.monitoring = true
	proximityArea.body_entered.connect(objectEntered)
	proximityArea.body_exited.connect(objectExited)

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction.normalized() * SPEED
	move_and_slide()

# Track objects in proximity

var nearbyObjects: Dictionary[int, Node2D] = {}

func objectEntered(rhs: Area2D) -> void:
	if nearbyObjects.has(rhs.get_instance_id()):
		return
	nearbyObjects.set(rhs.get_instance_id(), rhs)
	
func objectExited(rhs: Area2D) -> void:
	nearbyObjects.erase(rhs)
