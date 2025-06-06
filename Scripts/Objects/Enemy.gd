extends Area2D

const SPEED = 100.0
const START = Vector2(0, 0)
const END = Vector2(200, 0)

var direction = 1

func _ready():
	body_entered.connect(_on_body_entered)
	position = START

func _process(delta):
	position.x += direction * SPEED * delta
	
	if direction == 1 and position.x >= END.x:
		direction = -1
	elif direction == -1 and position.x <= START.x:
		direction = 1
		
func _on_body_entered(body):
	print('body')
	if body.name == "Player":
		body.position = Vector2(-358, 112)  
