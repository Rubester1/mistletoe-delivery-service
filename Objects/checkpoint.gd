extends Node2D

@onready var player: CharacterBody2D = get_node("../../Player")

func _ready() -> void:
	print(player)

func _process(_delta: float) -> void:
	if player.respawn_location == position:
		$Sprite2D.modulate = Color(1, 1, 1)
	else:
		$Sprite2D.modulate = Color(0.5, 0.5, 0.5)

func _on_area_2d_body_entered(_body: Node2D) -> void:
	player.respawn_location = position
	print("checkpoint'd")
