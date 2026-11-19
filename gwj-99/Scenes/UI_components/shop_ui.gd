extends Control

enum Effects{
	PlayerHealth,
	PlayerDMG,
	PlayerIncreaseCurrentHealth
}

@export var list_of_item_names: Array[String]
@export var list_of_items_disc: Array[String]
@export var list_of_items_effecting: Array[Effects]
@export var Items_change_value: Array[int]
@export var item_cost: Array[int]
@export var shop_item: PackedScene
@onready var shop_layout: VBoxContainer = $PanelContainer/ShopLayout

func _ready() -> void:
	make_shop_stuff(list_of_items_disc.size())
	SignalHub.shop_buy_button_pressed.connect(on_item_bought)

func make_shop_stuff(items_spawn: int) -> void:
	for i in items_spawn:
		await get_tree().create_timer(0.1).timeout
		var random_number = randi_range(0, list_of_item_names.size() - 1)
		var n_item = shop_item.instantiate()
		shop_layout.add_child(n_item)
		n_item.item_name.text = str(list_of_item_names.get(random_number))
		n_item.item_disc.text = str(list_of_items_disc.get(random_number))
		n_item.value = Items_change_value.get(random_number)
		n_item.effecting = list_of_items_effecting.get(random_number)
		n_item.cost = item_cost.get(random_number)
		n_item.buy_button.text = str("cost ", item_cost.get(random_number))
		list_of_item_names.remove_at(random_number)
		list_of_items_disc.remove_at(random_number)
		list_of_items_effecting.remove_at(random_number)
		Items_change_value.remove_at(random_number)
		item_cost.remove_at(random_number)

func on_item_bought(item_is_effecting: Effects, chnaged_by: int) -> void:
	match item_is_effecting:
		0:
			SignalHub.emit_player_change_health(chnaged_by)
		1:
			SignalHub.emit_player_change_DMG(chnaged_by)
		2:
			SignalHub.emit_change_player_health(chnaged_by)
