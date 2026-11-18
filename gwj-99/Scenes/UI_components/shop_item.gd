extends Control

@onready var item_name: Label = $HBoxContainer/ItemName
@onready var item_disc: Label = $HBoxContainer/ItemDisc
@onready var buy_button: Button = $HBoxContainer/BuyButton

var effecting: int
var value: int

func _on_buy_button_pressed() -> void:
	SignalHub.emit_shop_buy_button_pressed(effecting, value)
