extends Area2D

# FUCK
@export var SPEED := 100.0
@export var END := Vector2(0, 0) 

var start_position := Vector2.ZERO
var direction := 1

func _ready():
	start_position = self.global_position
	body_entered.connect(_on_body_entered)

func _process(delta):
	var end_position = start_position + END
	var target = end_position if direction == 1 else start_position
	target += Vector2(-450, -300) # I dont know why its off by this much so I added this to account for it LOL¬!!!
	position = position.move_toward(target, SPEED * delta)
	if position.distance_to(target) <= SPEED * delta:
		position = target
		direction *= -1


func _on_body_entered(body):
	if body.name == "Player":
		body.position = Vector2(-358, 112)
