extends Area2D

signal self_collected

func _ready() -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	self_collected.emit()
	queue_free()
