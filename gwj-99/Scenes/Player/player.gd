extends CharacterBody3D


@export var speed: float = 10.0
@export var jump_strength: float = 5.0

@onready var head: Node3D = $Head
@onready var muzzle_flash: GPUParticles3D = $Head/MuzzleFlash
@onready var health_bar: ProgressBar = $"../PlayerUI/HealthBar"
@onready var hitbox: Area3D = $Hitbox

var dir: Vector3
var mouse_sensitivity: float = .005
var health:float = 100
var is_dead:bool = false

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	await get_tree().create_timer(0.1).timeout
	SignalHub.emit_player(self)
	print("Player ready reached")
	health_bar.init_health(health)

func _physics_process(delta: float) -> void:
	dir.z = Input.get_axis("move_forward", "move_backward")
	dir.x = Input.get_axis("move_left", "move_right")
	dir = (transform.basis * Vector3(dir.x, 0, dir.z)).normalized()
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
	elif Input.is_action_just_pressed("TestDmg"):
		damage(10)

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
