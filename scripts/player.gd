extends CharacterBody2D

@export var speed: float = 70.0
@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D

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
		collision.position.x = 1.0
		collision.position.y = 0.5
	elif direction.x < 0:
		sprite.play("idle left_right")
		sprite.flip_h = false
		collision.position.x = 1.0
		collision.position.y = 0.5
	elif direction.y > 0:
		sprite.play("idle front")
		collision.position.x = 0
		collision.position.y = 1.0
	elif direction.y < 0:
		sprite.play("idle back")
		collision.position.x = 0
		collision.position.y = 0
