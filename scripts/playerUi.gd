extends CenterContainer
class_name PlayerUI

@export var circularProgress: CircularProgress
@export var actionKey: TextureRect
@export var actionLabel: Label

enum UiDisplay {None, CircularProgress, ActionLabel}

var currentDisplay: UiDisplay = UiDisplay.None

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hideAll()

func hideAll() -> void:
	circularProgress.visible = false
	actionKey.visible = false
	actionLabel.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
