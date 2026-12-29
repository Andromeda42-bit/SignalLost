extends Sprite2D

@onready var press_e = $"../press e"
@onready var warningm = $"../ui/warningmt"
var player_nearby = false
var d_open = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func close_d():
	d_open=false
	warningm.visible =false
	
func open_d():
	d_open=true
	warningm.visible= true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_nearby and Input.is_action_just_pressed("terminal"):
		if d_open:
			close_d()
		else:
			open_d()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		press_e.visible=true
		player_nearby = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		press_e.visible=false
		player_nearby=false
