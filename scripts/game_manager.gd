extends Node

var gameplay: Node2D
var current_level = 0
var points: int = 0

var levelarray: Array

func _ready() -> void:
	gameplay = get_tree().get_first_node_in_group("gameplay")

func change_level(level_number):
	
	var loaded_level := gameplay.get_child(0)
	if loaded_level:
		loaded_level.queue_free()
	current_level += 1
	current_level = level_number
	var level_string = "res://scenes/level0" + str(current_level) + ".tscn"
	print(level_string)
 	gameplay.add_child(load(level_string).instantiate())

func init(level_string):
	if level_string == "level_1":
		change_level(1)
	if level_string == "level_2":
		change_level(2)
