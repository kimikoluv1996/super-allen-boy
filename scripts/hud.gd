extends Control

@export var has_key: bool
var debug = true

@export var coin_count := 0

func _ready() -> void:
	$CoinCount.frame = 0

func _process(delta: float) -> void:
	$CoinCount.frame = coin_count
	if has_key: 
		$Key_HUD.frame = 1
