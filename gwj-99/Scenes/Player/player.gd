extends CharacterBody3D


@export var speed: float = 10.0
@export var jump_strength: float = 5.0

var dir: Vector3

func _physics_process(delta: float) -> void:
	dir.z = Input.get_axis("move_forward", "move_backward")
	dir.x = Input.get_axis("move_left", "move_right")
	
	if !is_on_floor():
		velocity += get_gravity() * delta * 2
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y += jump_strength * 2
	
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	
	move_and_slide()
	if Input.is_action_just_pressed("Test"):
		SignalHub.emit_DCRF(GlobalVars.current_room)
		print("current room is ", GlobalVars.current_room)
