extends CharacterBody3D

# CONSTANTS
@export var SPEED: float
# STATES
enum State{IDLE, WAIT_MOVE,MOVING}
var state : State = State.IDLE
var idle_wait_time : float = 1.5
var idle_timer_count : float = 0
var player:CharacterBody3D
var health: int = 100
var bullet = preload("res://Scenes/Player/Bullet.tscn")
var dir: Vector3
var can_shoot = false

# NODES
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@onready var timer: Timer = $Timer
@onready var ray_cast_3d: RayCast3D = $RayCast3D
@onready var marker_3d: Marker3D = $Marker3D
@onready var shoot_timer: Timer = $ShootTimer

func _ready():
	SignalHub.player.connect(_on_player)
	if can_shoot:
		shoot_timer.start()

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		SPEED = 30.0
	else:
		SPEED=5.0
	dir = (navigation_agent_3d.get_next_path_position() - global_position).normalized()
	velocity = dir*SPEED
	move_and_slide()

func take_damage(damage_amount: int) -> void:
	health -= damage_amount
	if health <= 0:
		die()

func die() -> void:
	GlobalVars.enemies_killed+=1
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

func get_direction():
	var target: Vector3
	if ray_cast_3d.is_colliding():
		target = ray_cast_3d.get_collision_point()
	else:
		target = ray_cast_3d.to_global(ray_cast_3d.target_position)
	
	return marker_3d.global_position.direction_to(target)

func _on_shoot_timer_timeout() -> void:
	look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z))
	ray_cast_3d.look_at(player.global_position)
	var n_bullet = bullet.instantiate()
	get_parent().add_child(n_bullet)
	n_bullet.shooter = self
	n_bullet.global_position = marker_3d.global_position
	n_bullet.global_rotation = marker_3d.global_rotation
	n_bullet.direction = get_direction()
