extends TextEdit

@onready var player = get_node("/root/Main/Player")
var health: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = player.health
	text = 'Health: %d' % health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	health = player.health
	text = 'Health: %d' % health
