extends Area2D

# FUCK
# Enemy Usage
# The END export is the position the enemy will go to
# it will then return to its original position
# IMPORTANT: MAKE SURE TO DESELECT THE BOX ON THE LEFT
# BEFORE RUNNING THE CODE OR IT WONT UPDATE 

@export var SPEED := 100.0
@onready var end = $End

var start_position := Vector2.ZERO
var direction := 1
var END: Vector2 = Vector2.ZERO

func _ready():
	end.set_visible(false)
	start_position = get_position()
	print(start_position)
	END = end.get_position() + start_position
	print(END)
	body_entered.connect(_on_body_entered)

func _process(delta):
	var target = END if direction == 1 else start_position
	position = position.move_toward(target, SPEED * delta)

	if position.distance_to(target) <= 1:
		position = target
		direction *= -1

# TO BE IMPROVED
func _on_body_entered(body):
	if body.name == "Player":
		var normal_state = get_node("/root/Main/Player/PlayerStateControl/NORMAL")
		normal_state.finished.emit("DEAD")
