extends MeshInstance2D


@onready var costume3: MeshInstance2D = get_node("../costume2/costume3")

func color(r, g, b, a):
	return Color(r/255,g/255,b/255,a)
	
func _ready() -> void:
	costume3.modulate = color(255,100,255,1)
