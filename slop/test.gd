extends Node2D

@onready var costume1: MeshInstance2D = $costume1
#@onready var costume2: MeshInstance2D = $costume2
@onready var costume3: MeshInstance2D = costume1.get_node("../costume2/costume3")

@onready var costume5: MeshInstance2D = $"costume4/costume5"

# .get_parent().get_parent().get_parent().get_node("Player")
# .get_node("../../../Player")
# .get_parent()



#match styatemetn - if, elif, else, for, match, return, pass
#signals 😱😱😱
#await 
# .instantiate()


# + - * / % 

# == <= >=



#@export var health: int = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	costume5.position = Vector2(10, 10)
	print("😱😱😱")
	randf_range(1.1, 1.9)
	randi_range(1, 67)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
# 
