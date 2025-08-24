extends BasicNPC_Inherit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	super(_delta)
	if Input.is_action_just_pressed("special_action"):
		special_action()

func special_action() -> void:
	prints("This is a special action.")
