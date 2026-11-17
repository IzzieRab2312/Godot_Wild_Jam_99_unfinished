extends Control

@onready var boss_bar: ProgressBar = $BossBar
@onready var boss_name_Label: Label = $BossBar/BossName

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
	boss_bar.show()

func update_boss_bar(new_value) -> void:
	boss_bar.value = new_value
