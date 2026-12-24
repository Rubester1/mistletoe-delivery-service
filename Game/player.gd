extends CharacterBody2D
class_name Player


const SPEED = 350.0
const JUMP_VELOCITY = -580.0*1.5
var looking_direction: String = "Right"
var respawn_location: Vector2

var can_grab_object: RigidBody2D
var holding_object := false
@onready var raycast :RayCast2D = $"Hands/RayCast2D"
@onready var floor_raycast: RayCast2D = $FloorRayCast2D
@onready var mistletoe: RigidBody2D = get_node("../Mistletoe")

var direction := Input.get_axis("left", "right")
var can_walljump := false
var can_pull := false
var can_move := true

@export var coyote_duration: float = 0.1
var coyote_timer: float = 0.0



func reset():
	mistletoe.can_sleep = false
	mistletoe.sleeping = false
	position = respawn_location
	
	if can_grab_object != null:
		holding_object = false
		can_grab_object.reparent(get_parent())
		can_grab_object.freeze = false
		can_grab_object.linear_velocity = Vector2(0,0)
		await get_tree().create_timer(0.01).timeout
		if can_grab_object != null:
			can_grab_object.get_node("CollisionShape2D").disabled = false
		can_grab_object = null
	
	velocity = Vector2(0, 0)
	mistletoe.linear_velocity = Vector2(0, 0)
	mistletoe.teleport_ball_to = respawn_location + Vector2(60, 0)
	mistletoe.linear_velocity = Vector2(0, 0)
	mistletoe.linear_velocity = Vector2(0, 0)
	mistletoe.linear_velocity = Vector2(0, 0)
	mistletoe.linear_velocity = Vector2(0, 0)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		reset()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		coyote_timer -= delta
		if is_on_wall_only() and direction == -get_wall_normal().x and velocity.y > 0:
			velocity.y = 250
			if can_walljump and Input.is_action_just_pressed("jump"):
				can_move = false
				velocity = Vector2(get_wall_normal().x*SPEED, JUMP_VELOCITY/1.2)
				can_walljump = false
				await get_tree().create_timer(0.2).timeout
				can_move = true
		else:
			if holding_object:
				velocity += (get_gravity()*3.5) * delta
			elif not holding_object:
				velocity += (get_gravity()*3.5/1.5) * delta
	else:
		can_walljump = true
		can_pull = true
		coyote_timer = coyote_duration
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		coyote_timer = 0.0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("left", "right")
	if direction and can_move:
		velocity.x = direction * SPEED
	elif can_move:
		velocity.x = move_toward(velocity.x, 0, SPEED-SPEED/3)
	
	if get_global_mouse_position().x < position.x:
		$CanMirror.scale.x = -1
	elif get_global_mouse_position().x >= position.x:
		$CanMirror.scale.x = 1
		
	$Hands.look_at(get_global_mouse_position())

	if can_grab_object != null and Input.is_action_just_pressed("pick up"):
		can_grab_object.reparent($Hands)
		can_grab_object.position = Vector2(50, 0)
		can_grab_object.freeze = true
		can_grab_object.linear_velocity = Vector2(0,0)
		can_grab_object.get_node("CollisionShape2D").disabled = true
		holding_object = true

	if holding_object == true:
		if Input.is_action_just_pressed("throw"):
			if raycast.is_colliding():
				print("Cannot throw now")
			else:
				holding_object = false
				can_grab_object.reparent(get_parent())
				can_grab_object.freeze = false
				can_grab_object.linear_velocity = Vector2(0,0)
				can_grab_object.linear_velocity = can_grab_object.position.direction_to(get_global_mouse_position())*650
				await get_tree().create_timer(0.01).timeout
				if can_grab_object != null:
					can_grab_object.get_node("CollisionShape2D").disabled = false
				can_grab_object = null
		elif Input.is_action_just_pressed("drop"):
			if floor_raycast.is_colliding():
				print("Cannot drop now")
			else:
				holding_object = false
				can_grab_object.reparent(get_parent())
				can_grab_object.freeze = false
				can_grab_object.linear_velocity = Vector2(0,0)
				await get_tree().create_timer(0.1).timeout
				can_grab_object.get_node("CollisionShape2D").disabled = false
				can_grab_object = null
	else:
		if Input.is_action_just_pressed("pull") and can_pull:
			can_move = false
			self.velocity = self.position.direction_to(mistletoe.position)*1000
			can_pull = false
			await get_tree().create_timer(0.2).timeout
			can_move = true
	
	

	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	can_grab_object = body
	can_move = true
	#print(body)
	#print(can_grab_object)

func _on_area_2d_body_exited(_body: Node2D) -> void:
	if not holding_object:
		can_grab_object = null
	#print(body)
	#print(can_grab_object)
	


func _on_death_hitbox_body_entered(body: Node2D) -> void:
	print(body)
	reset()
