extends Node3D

@export var ducks: Array[DuckChance] = []

@export var sounds: Array[AudioStreamMP3] = []


var CombinedDuckChance = 0
var IsRunning: bool = false



func _ready() -> void:
	for x in ducks.size():
		CombinedDuckChance += ducks[x].Chance
	
	Global.duck_types = ducks.size()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("Spawn")and not IsRunning:
		print("spawn")
		$AnimationPlayer.play("LeverPull")
		var duck_id = _random_duck()
		var child = ducks[duck_id].Scene.instantiate()
		
		if Global.found_ducks.has(duck_id):
			print("uwu")
		else:
			Global.found_ducks.append(duck_id)
		
		
		
		add_child(child)
		child.global_position = $DuckSpawn.global_position
		
		var direction = Vector3($DuckVelocity.global_position - $DuckSpawn.global_position).normalized()
		child.apply_force(direction*100, $DuckSpawn.global_position)
		
		Global.ducks_number += 1
		IsRunning = true
		$CanRun.start()
		$AudioStreamPlayer3D.stream = sounds.pick_random()
		$AudioStreamPlayer3D.play()
	



func _random_duck():
	var rng = randf_range(0,CombinedDuckChance)
	var ananas = 0
	for x in ducks.size():
		if ananas + ducks[x].Chance <= rng:
			ananas += ducks[x].Chance
		else:
			return x


func _on_can_run_timeout() -> void:
	IsRunning = false
