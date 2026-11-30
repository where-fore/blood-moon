extends Resource
class_name UnlockData

@export var description:String
@export var cost_supply:Supply
@export var cost_value:int
@export var bonus_stat:Stats.Names
@export var bonus_value:int

func get_unlock_tooltip_text() -> String:
	var text_to_send:String = str("Increases ", Stats.display_names[bonus_stat], " by ", bonus_value)
	if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"
	return text_to_send

func get_cost_tooltip_text() -> String:
	var text_to_send:String = str("Costs ", cost_value, " ", SupplyNames.display_names[cost_supply.name])
	return text_to_send
