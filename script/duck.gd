extends RigidBody3D
class_name DUCK

@export var sounds: Array[AudioStreamMP3] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$quack.wait_time = randf_range(1, 60)
	$quack.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _collision(b: bool):
	if b: 
		$Collision.disabled = false
	else:
		$Collision.disabled = true


func _on_quack_timeout() -> void:
	pass # Replace with function body.
	$AudioStreamPlayer3D.stream = sounds.pick_random()
	$AudioStreamPlayer3D.play()
	
	$quack.wait_time = randf_range(1, 60)
	$quack.start()
