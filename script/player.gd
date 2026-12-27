
extends CharacterBody2D

@export var speed = 70.0

@onready var animated_sprite = $Visual

var last_direction = "down"


func _physics_process(delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
        "move_down"
	)

	velocity = direction * speed

	if direction != Vector2.ZERO:

		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				last_direction = "right"
			else:
				last_direction = "left"
		else:
			if direction.y > 0:
				last_direction = "down"
			else:
				last_direction = "up"

		animated_sprite.play("walk_" + last_direction)

	else:
		animated_sprite.play("idle_" + last_direction)

	move_and_slide()
