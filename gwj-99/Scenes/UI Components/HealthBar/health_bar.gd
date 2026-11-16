extends ProgressBar

@onready var damage_bar: ProgressBar = $DamageBar
@onready var timer: Timer = $Timer
var health = 0 : set = _set_health

func _ready() -> void:
	pass # Replace with function body.

func _set_health(new_health):
	var prev_health = health
	health = min(max_value,new_health)
	value=health
	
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
	damage_bar.value = health
