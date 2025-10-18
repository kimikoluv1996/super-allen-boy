extends CharacterBody2D

var coin_count = 0
var has_key = false
var move_speed = 200
var air_speed = 190
var double_jump_height = 100

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	if not is_on_floor():
		velocity += get_gravity() * delta
		velocity.x = direction * air_speed

	else:
		$JumpTimer.start()
		velocity.x = direction * move_speed
		if Input.is_action_pressed("ui_accept"):
			velocity.y = -550
		if Input.is_action_pressed("sprint"):
			move_speed = 450
		else:
			move_speed = 200
	
	_handle_animation(velocity)
	move_and_slide()
	
	if has_key:
		$CanvasLayer/Hud.has_key = true

func _handle_animation(v):
	if v.x != 0:
		$AnimatedSprite2D.play("walk")
		if v.x < 0:
			$AnimatedSprite2D.flip_h = true
		elif v.x > 0:
			$AnimatedSprite2D.flip_h = false
	else: $AnimatedSprite2D.play("idle")


func _on_coin_body_entered(body: Node2D) -> void:
	coin_count += 1
	$CanvasLayer/Hud.coin_count += 1


func _on_exit_key_self_collected() -> void:
	has_key = true
