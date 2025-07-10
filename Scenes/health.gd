extends TextEdit

var health:int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = 'Health: %d' % health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	text = 'Health: %d' % health
