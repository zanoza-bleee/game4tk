
extends CharacterBody2D

@export var speed = 70.0
@export var is_player_controlled = true
@export var follow_target: Node2D
@export var follow_distance = 20.0

@onready var animated_sprite = $Visual

var last_direction = "down"
var path_history: Array[Vector2] = []


func _ready():
	path_history.append(global_position)


func _physics_process(_delta):

	var direction = Vector2.ZERO

	if is_player_controlled:

		direction = Input.get_vector(
			"move_left",
			"move_right",
			"move_up",
            "move_down"
		)

	elif follow_target != null:

		var target_position = get_follow_position()

		if global_position.distance_to(target_position) > 3:
			direction = global_position.direction_to(target_position)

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

	save_position()


func save_position():

	if path_history.is_empty():
		path_history.append(global_position)

	elif path_history[-1].distance_to(global_position) >= 2:
		path_history.append(global_position)

	if path_history.size() > 2000:
		path_history.pop_front()


func get_follow_position() -> Vector2:

	var history = follow_target.get("path_history")

	if history == null or history.size() < 2:
		return global_position

	var distance_left = follow_distance
	var current_position = history[-1]

	for i in range(history.size() - 2, -1, -1):

		var previous_position = history[i]
		var segment_length = current_position.distance_to(previous_position)

		if segment_length >= distance_left:

			var part = distance_left / segment_length

			return current_position.lerp(previous_position, part)

		distance_left -= segment_length
		current_position = previous_position

	return history[0]
