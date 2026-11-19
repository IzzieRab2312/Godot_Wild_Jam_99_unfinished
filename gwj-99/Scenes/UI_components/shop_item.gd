extends Control

@onready var item_name: Label = $HBoxContainer/ItemName
@onready var item_disc: Label = $HBoxContainer/ItemDisc
@onready var buy_button: Button = $HBoxContainer/BuyButton

var effecting: int
var value: int
var cost: int

func _on_buy_button_pressed() -> void:
	print("button pressed!")
	if GlobalVars.scraps >= cost:
		SignalHub.emit_shop_buy_button_pressed(effecting, value)
		GlobalVars.scraps -= cost
