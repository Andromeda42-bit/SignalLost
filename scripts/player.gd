extends CharacterBody2D

@export var speed: float = 70.0
@onready var sprite = $Sprite2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)
	velocity = direction*speed
	move_and_slide()
	
	if direction.x > 0:
		sprite.play("idle left_right")
		sprite.flip_h = true
	elif direction.x < 0:
		sprite.play("idle left_right")
		sprite.flip_h = false
	elif direction.y > 0:
		sprite.play("idle front")
	elif direction.y < 0:
		sprite.play("idle back")
