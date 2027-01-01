extends Control
@onready var preciever = $puzzlemain/circuit/tile3r1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var image = preciever.texture_normal.get_image()
	image.flip_y()
	preciever.texture_normal = ImageTexture.create_from_image(image)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
