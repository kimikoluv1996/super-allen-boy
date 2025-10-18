extends Node2D

class_name Level

@export var level_score = 0
@export var level_number: int
var level_timer = 0
var coins_collected = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	level_timer += 1

func _on_goal_change_level() -> void:
	#var time_score = level_timer * 10
	#var coin_score = coins_collected * 100
	#level_score = coin_score + time_score
	#$EndScreen.visible = true
	#$Results_timer.start()
	#level_complete.emit()
	g_manager.change_level(level_number + 1)
	pass

func _on_coin_body_entered():
	coins_collected += 1

func next_level():
	pass
