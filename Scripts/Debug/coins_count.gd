extends TextEdit

var coin:int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = 'Coins: %d' % coin


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	text = 'Coins: %d' % coin
