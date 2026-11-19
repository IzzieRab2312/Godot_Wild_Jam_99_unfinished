extends CharacterBody3D


@export var speed: float = 10.0
@export var jump_strength: float = 10.0
@export var bullet: PackedScene
@export var muzzle_flashes: Array[GPUParticles3D]

@onready var health_bar: ProgressBar = $"../CanvasLayer/HealthBar"
@onready var head: Node3D = $Head
@onready var shoot_point: Marker3D = $Head/ShootPoint
@onready var ray_cast_3d: RayCast3D = $Head/RayCast3D
@onready var raycast_edn: Node3D = $Head/RayCast3D/RaycastEdn
@onready var hitbox: Area3D = $hitBox

var dir: Vector3
var mouse_sensitivity: float = .005
var current_muzzle_flash: int = 0
var health:float = 100
var max_health: float = 100
var is_dead:bool = false
var invincible : bool = true
var has_gun: bool = true
var gun_damage: int = 10
var sword_damage: int = 20
var DMG_multiplier: int = 1
var can_turn: bool = true

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	await get_tree().create_timer(0.1).timeout
	SignalHub.emit_player(self)
	health_bar.init_health(health)
	SignalHub.player_change_DMG.connect(new_DMG_multiplier)
	SignalHub.player_change_health.connect(New_max_health)
	SignalHub.change_player_health.connect(damage)
	SignalHub.stop_player_turning.connect(player_turning)
	#await get_tree().create_timer(0.09).timeout
#	global_position = Vector3(0, 0.3, 0)

func player_turning(turning: bool) -> void:
	can_turn = turning

func New_max_health(increase_Value: int) -> void:
	max_health += increase_Value
	health_bar.new_max_health(max_health)

func new_DMG_multiplier(new_multiplier: int) -> void:
	DMG_multiplier += new_multiplier

func _physics_process(delta: float) -> void:
	if invincible:
		global_position = Vector3(0, 0.3, 0)
		
	
	dir.z = Input.get_axis("move_forward", "move_backward")
	dir.x = Input.get_axis("move_left", "move_right")
	dir = (transform.basis * Vector3(dir.x, 0, dir.z)).normalized()
	if !is_on_floor():
		velocity += get_gravity() * delta * 2
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y += jump_strength * 2
	
	if Input.is_action_just_pressed("Shoot") and has_gun and can_turn:
		var n_bullet = bullet.instantiate()
		print(muzzle_flashes.get(current_muzzle_flash))
		muzzle_flashes.get(current_muzzle_flash).emitting = true
		get_parent().add_child(n_bullet)
		n_bullet.global_position = shoot_point.global_position
		n_bullet.global_rotation = shoot_point.global_rotation
		n_bullet.damage = gun_damage * DMG_multiplier
		n_bullet.direction = get_direction()
		current_muzzle_flash += 1
		if current_muzzle_flash >= muzzle_flashes.size():
			current_muzzle_flash = 0
	
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	
	move_and_slide()
	if Input.is_action_just_pressed("Test"):
		SignalHub.emit_DCRF(GlobalVars.current_room)

func get_direction() -> Vector3:
	var target: Vector3
	
	if ray_cast_3d.is_colliding():
		target = ray_cast_3d.get_collision_point()
	else:
		target = raycast_edn.global_position
	
	return shoot_point.global_position.direction_to(target)

func _input(event) -> void:
	if event is InputEventMouseMotion:
		if can_turn:
			look_around(event.relative)

func look_around(relative:Vector2) -> void:
	rotate_y(-relative.x * mouse_sensitivity)
	head.rotate_x(-relative.y * mouse_sensitivity)
	head.rotation.x = clampf(head.rotation.x, -PI/2, PI/2)

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func damage(value):
	health -= value
	if health<=0:
		is_dead=true
		SignalHub.game_over.emit()
	if health >= max_health:
		health = max_health
	health_bar.health = health

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy") and !invincible:
		while is_instance_valid(body) and hitbox.overlaps_body(body) and not is_dead:
			damage(10)
			await get_tree().create_timer(0.5).timeout


func _on_invincible_timer_timeout() -> void:
	invincible = false
