extends Node

enum levels { LEVEL01, LEVEL02 }
@export var level_array: Array = [2]
@export var current_level: levels = levels.LEVEL01
@onready var gameplay := $gameplay

func _ready() -> void:
	match current_level:
		levels.LEVEL01:
			print("level 1")
		levels.LEVEL02:
			pass
