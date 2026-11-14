extends CharacterBody3D

# CONSTANTS
@export var SPEED: float = 10.0
var dir: Vector3

# STATES
enum State{IDLE, WAIT_MOVE,MOVING}
var state : State = State.IDLE
var idle_wait_time : float = 1.5
var idle_timer_count : float = 0

# NODES
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D


func _physics_process(delta: float) -> void:	
	velocity += get_gravity()*delta
	
	match state:
		State.IDLE:
			_on_idle()
		State.WAIT_MOVE:
			_on_wait_move(delta)
		State.MOVING:
			_on_move()
	move_and_slide()

func _on_idle():
	velocity = Vector3.ZERO
	idle_timer_count = idle_wait_time
	state = State.WAIT_MOVE

func _on_wait_move(delta):
	idle_timer_count-= delta
	
	if idle_timer_count<=0.0:
		var target = get_new_target_location()
		navigation_agent_3d.target_position=target
		state = State.MOVING

func _on_move():
	var current_position = global_transform.origin
	var next_position = navigation_agent_3d.get_next_path_position()
	var direction = (next_position-current_position).normalized()
	velocity = direction*SPEED


func get_new_target_location():
	var offset_x = randf_range(0.5,1.5) * (-1 if randf()<0.5 else 1)
	var offset_z = randf_range(0.5,1.5) * (-1 if randf()<0.5 else 1)
	return global_transform.origin + Vector3(offset_x,0,offset_z)
