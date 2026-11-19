extends CharacterBody3D

# CONSTANTS
@export var SPEED: float
var dir: Vector3
@onready var timer: Timer = $Timer
@export var boss_name: String

# STATES
#enum State{IDLE, LOADING_ATTACK ,ATTACK}
enum State{IDLE, WAIT_MOVE,MOVING,ATTACK}
var state : State = State.IDLE
var idle_wait_time : float = 1.5
var idle_timer_count : float = 0
var player:CharacterBody3D
var health: int = 500
var delt
var attack_timer = 0
# NODES
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@export var hand : PackedScene

func _ready():
	SignalHub.player.connect(_on_player)
	SignalHub.emit_boss_fight_started(boss_name, health)
	
func _physics_process(delta: float) -> void:
	delt = delta
	if !is_on_floor():
		SPEED = 30.0
	else:
		SPEED=2.0
		
	dir= to_local(navigation_agent_3d.get_next_path_position()).normalized()
	velocity = dir*SPEED
	match state:
		State.IDLE:
			_on_idle()
		State.WAIT_MOVE:
			_on_wait_move(delta)
		State.MOVING:
			_on_move()
		State.ATTACK:
			_on_attack(delta)
	move_and_slide()

func _on_idle():
	velocity = Vector3.ZERO
	idle_timer_count = idle_wait_time
	state = State.WAIT_MOVE

func _on_wait_move(delta):
	idle_timer_count-= delta
	if idle_timer_count<=0.0:
		_start_attack()

func _on_move():
	var current_position = global_transform.origin
	var next_position = navigation_agent_3d.get_next_path_position()
	var direction = (next_position-current_position).normalized()
	print("Moving")
	velocity = direction*SPEED

func _start_attack():
	state = State.ATTACK
	attack_timer = 5
	var n_hand = hand.instantiate()
	get_parent().add_child(n_hand)
	n_hand.global_position = player.global_position
	n_hand.global_position.y = player.global_position.y + 2
	
func _on_attack(delta):
	attack_timer -= delta
	if attack_timer <= 0.0:
		state = State.IDLE

func take_damage(damage_amount: int) -> void:
	health -= damage_amount
	SignalHub.emit_boss_takes_damage(health)
	if health <= 0:
		die()

func die() -> void:
	SignalHub.emit_boss_defeated()
	SignalHub.emit_DCRF(GlobalVars.current_room)
	queue_free()
	SignalHub.emit_enemy_died()

func _on_player(player_node):
	player = player_node

func get_new_target_location():
	var offset_x = randf_range(0.5,1.5) * (-1 if randf()<0.5 else 1)
	var offset_z = randf_range(0.5,1.5) * (-1 if randf()<0.5 else 1)
	return global_transform.origin + Vector3(offset_x,0,offset_z)

func _on_timer_timeout() -> void:
	if player != null:
		var next_position = player.global_position
		navigation_agent_3d.target_position = next_position

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player") and state == State.IDLE:
		state = State.WAIT_MOVE
		idle_timer_count=idle_wait_time
