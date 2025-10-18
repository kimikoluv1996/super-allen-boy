extends Area2D

@export var locked = true
var player_has_key = false

@onready var label = $Label
var message = "The door is locked. Go find the key!"
signal change_level

# change the scene if the player has a key, if not
# display a text box saying the door is locked

func _process(delta: float) -> void:
	tutorial_label(message)

func _on_exit_key_body_entered(body: Node2D) -> void:
	locked = false
	player_has_key = true
	print("door unlocked")
	message = "Enter the door to go to the next level!"

func _on_body_entered(body: Node2D) -> void:
	if not locked:
		change_level.emit()

func tutorial_label(message):
	if label:
		label.text = message
