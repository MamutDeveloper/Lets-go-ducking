extends CharacterBody3D


const SPEED = 2.5
const SPRINT_SPEED = 4.0
const JUMP_VELOCITY = 4.5
var speed = SPEED


var is_holding: bool = false
var hold_duck: RigidBody3D




func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_pressed("Sprint"):
		speed = SPRINT_SPEED
	else:
		speed = SPEED

	
	if Input.is_action_pressed("crouch"):
		$CollisionShape3D.shape.height = 0.8
	else:
		$CollisionShape3D.shape.height = 1.6





	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
			
	if Input.is_action_just_pressed("pick_up"):
		if is_holding:
			var child = $Head/hand/DuckPosition.get_child(0)
			child.reparent(get_parent())
			child.freeze =  false
			child._collision(true)
			child.apply_force(-$Head/Camera3D.get_global_transform().basis.z * 100, $Head/Camera3D.global_position)
			
			
			is_holding = false
		else:
			var collider = $Head/Camera3D/RayCast3D.get_collider()
			if collider != null:
				if collider.is_in_group("duck"):
					collider.reparent($Head/hand/DuckPosition)
					collider.position = Vector3.ZERO
					collider.freeze = true
					collider._collision(false)
					is_holding = true
					collider.rotation = Vector3.ZERO
	
	
	


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation.y -= event.screen_relative.x * 0.002
		$Head.rotation.x -= event.screen_relative.y * 0.002
		$Head.rotation.x = clamp($Head.rotation.x, deg_to_rad(-80), deg_to_rad(80))
		
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	
		
		


func _process(delta: float) -> void:
	_update_text()

func _update_text():
	$Control/VBoxContainer/HBoxContainer2/Number.text = str(Global.ducks_number)
	$Control/VBoxContainer/HBoxContainer/Found.text = String("Found:" +str(Global.found_ducks.size()) + "/" + str(Global.duck_types))
