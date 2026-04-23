extends Camera2D

var fixed_y

func _ready():
	fixed_y = global_position.y

func _process(delta):
	global_position.y = fixed_y
