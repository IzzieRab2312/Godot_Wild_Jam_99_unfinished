extends CharacterBody3D


@export var speed: float = 10.0
@export var jump_strength: float = 10.0
@export var bullet: PackedScene
@export var muzzle_flashes: Array[GPUParticles3D]

@onready var head: Node3D = $Head
<<<<<<< HEAD
@onready var shoot_point: Marker3D = $Head/ShootPoint
@onready var ray_cast_3d: RayCast3D = $Head/RayCast3D
@onready var raycast_edn: Node3D = $Head/RayCast3D/RaycastEdn

var dir: Vector3
var mouse_sensitivity: float = .005
var current_muzzle_flash: int = 0
=======
@onready var muzzle_flash: GPUParticles3D = $Head/MuzzleFlash
@onready var health_bar: ProgressBar = $"../PlayerUI/HealthBar"
@onready var hitbox: Area3D = $Hitbox

var dir: Vector3
var mouse_sensitivity: float = .005
var health:float = 100
var is_dead:bool = false
>>>>>>> GameOver

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	await get_tree().create_timer(0.1).timeout
	SignalHub.emit_player(self)
<<<<<<< HEAD
=======
	print("Player ready reached")
	health_bar.init_health(health)
>>>>>>> GameOver

func _physics_process(delta: float) -> void:
	dir.z = Input.get_axis("move_forward", "move_backward")
	dir.x = Input.get_axis("move_left", "move_right")
	dir = (transform.basis * Vector3(dir.x, 0, dir.z)).normalized()
	if !is_on_floor():
		velocity += get_gravity() * delta * 2
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y += jump_strength * 2
	
	if Input.is_action_just_pressed("Shoot"):
		var n_bullet = bullet.instantiate()
		muzzle_flashes.get(current_muzzle_flash).emitting = true
		get_parent().add_child(n_bullet)
		n_bullet.global_position = shoot_point.global_position
		n_bullet.global_rotation = shoot_point.global_rotation
		n_bullet.direction = get_direction()
		current_muzzle_flash += 1
		if current_muzzle_flash >= muzzle_flashes.size():
			current_muzzle_flash = 0
	
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	
	move_and_slide()
	if Input.is_action_just_pressed("Test"):
		SignalHub.emit_DCRF(GlobalVars.current_room)
<<<<<<< HEAD

func get_direction() -> Vector3:
	var target: Vector3
	
	if ray_cast_3d.is_colliding():
		target = ray_cast_3d.get_collision_point()
	else:
		target = raycast_edn.global_position
	
	return shoot_point.global_position.direction_to(target)
=======
		print("current room is ", GlobalVars.current_room)
	elif Input.is_action_just_pressed("TestDmg"):
		damage(10)
>>>>>>> GameOver

func _input(event) -> void:
	if event is InputEventMouseMotion:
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
	health_bar.health = health
	

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy"):
		while is_instance_valid(body) and hitbox.overlaps_body(body) and not is_dead:
			damage(10)
			await get_tree().create_timer(0.5).timeout
