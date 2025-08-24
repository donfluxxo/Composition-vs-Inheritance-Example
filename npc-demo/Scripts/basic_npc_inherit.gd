extends Node2D
class_name BasicNPC_Inherit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("action"):
		base_action()

func base_action() -> void:
	print("This is a basic action.")
