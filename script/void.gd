extends Node3D


@export var ducks: Array[DuckChance] = []







var CombinedDuckChance = 0

func _ready() -> void:
	for x in ducks.size():
		CombinedDuckChance += ducks[x].Chance
	
	
			for x in ducks.size():
			if ananas + ducks[x].Chance <= rng:
				ananas += ducks[x].Chance
			else:
				var child = ducks[x].Scene.instantiate()
				add_child(child)
				return
	



func _input(event):
	# Mouse in viewport coordinates.
	#if event is InputEventMouseButton:
	#	print("Mouse Click/Unclick at: ", event.position)
	#	
	#	var world_position = (event.position - Vector2(576, 324))*0.01
	#	print(world_position)
	#	push_ducks(world_position)
		
	
	if Input.is_action_just_pressed("Spawn"):
		print("spawn")
		
		var rng = randf_range(0,CombinedDuckChance)
		var ananas = 0
		
		for x in ducks.size():
			if ananas + ducks[x].Chance <= rng:
				ananas += ducks[x].Chance
			else:
				var child = ducks[x].Scene.instantiate()
				add_child(child)
				return
	
	


func push_ducks(pos: Vector2):
	for body in get_children():
		if body.is_in_group("duck"):
			var direction: Vector3 = Vector3($duck.position - Vector3(pos.x, 0, pos.y)).normalized()
			var power = sqrt(body.global_transform.origin.distance_to(Vector3(pos.x, 0, pos.y)))
			body.apply_force(10*direction/power, Vector3(pos.x, 0, pos.y))
			


func _on_static_body_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		push_ducks(Vector2(event_position.x, event_position.z))
		
