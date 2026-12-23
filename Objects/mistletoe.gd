extends RigidBody2D

var teleport_ball_to = null

func _integrate_forces(state):
	if teleport_ball_to != null:
		state.transform.origin = teleport_ball_to
		teleport_ball_to = null
