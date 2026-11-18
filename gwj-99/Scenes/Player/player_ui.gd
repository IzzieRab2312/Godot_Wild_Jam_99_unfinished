extends Control

@onready var boss_bar: ProgressBar = $BossBar
@onready var boss_name_Label: Label = $BossBar/BossName
@onready var timer: Timer = $BossBar/Timer
@onready var boss_damage_bar: ProgressBar = $BossBar/bossDamageBar

var health

func _ready() -> void:
	SignalHub.Boss_takes_damage.connect(update_boss_bar)
	SignalHub.boss_fight_started.connect(set_boss_statistics)
	SignalHub.boss_defeate.connect(on_boss_defeated)

func on_boss_defeated() -> void:
	boss_bar.hide()

func set_boss_statistics(boss_name: String, boss_max_health: int) -> void:
	boss_bar.max_value = boss_max_health
	boss_bar.value = boss_max_health
	boss_name_Label.text = str(boss_name)
	health = boss_max_health
	boss_damage_bar.max_value = boss_max_health
	boss_damage_bar.value = boss_max_health
	boss_bar.show()

func update_boss_bar(new_value) -> void:
	var prev_health = health
	health = min(boss_bar.max_value,new_value)
	boss_bar.value=health
	
	if health<=0:
		queue_free()
	
	if health < prev_health:
		timer.start()
	else:
		boss_damage_bar.value = health


func _on_timer_timeout() -> void:
	boss_damage_bar.value = health
