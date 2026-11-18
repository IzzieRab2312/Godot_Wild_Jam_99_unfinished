extends ProgressBar

@onready var damage_bar: ProgressBar = $DamageBar
@onready var timer: Timer = $Timer
var health = 0.0 : set = _set_health
var change_damage_bar: bool = false
var max_health: int = 100

func _process(delta: float) -> void:
	if value != health:
		value = lerp(value, health, 0.5)
	if value != health:
		damage_bar.value = lerp(damage_bar.value, health, 0.05)
	#if damage_bar.value <= health and change_damage_bar:
		#print("damage bar is equal to health")
		#change_damage_bar = false
		#damage_bar.value = health

func new_max_health(new_max_health: int) -> void:
	max_value = new_max_health
	damage_bar.max_value = new_max_health

func _set_health(new_health):
	var prev_health = health
	health = min(max_value,new_health)
	
	if health<=0:
		queue_free()
	
	if health < prev_health:
		timer.start()
	else:
		damage_bar.value = health

func init_health(start_health):
	max_value = start_health
	damage_bar.max_value = start_health
	health = start_health
	damage_bar.value = start_health

func _on_timer_timeout() -> void:
	change_damage_bar = true
