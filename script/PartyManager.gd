
extends Node2D

var characters = []
var active_index = 0


func _ready():
	characters = get_children()
	update_party()


func _process(_delta):

	if Input.is_action_just_pressed("switch_character"):
		active_index += 1

		if active_index >= characters.size():
			active_index = 0

		update_party()


func update_party():

	for i in range(characters.size()):

		var character_index = (active_index + i) % characters.size()
		var character = characters[character_index]

		if i == 0:
			character.set("is_player_controlled", true)
			character.set("follow_target", null)
		else:
			var previous_index = (active_index + i - 1) % characters.size()
			character.set("is_player_controlled", false)
			character.set("follow_target", characters[previous_index])

		var camera = character.get_node_or_null("Camera2D")

		if camera != null:
			camera.enabled = (i == 0)
