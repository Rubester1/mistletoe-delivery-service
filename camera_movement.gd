extends Node2D

@onready var camera: Camera2D = get_node("../../Camera2D")
var start_lerping := false

func _process(delta: float) -> void:
	if start_lerping:
		camera.position = camera.position.lerp(position, 10.0 * delta)

func _on_area_2d_body_entered(_body: Node2D) -> void:
	start_lerping = true
	print("camera'd")

func _on_area_2d_body_exited(_body: Node2D) -> void:
	start_lerping = false
