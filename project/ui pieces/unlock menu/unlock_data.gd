extends Resource
class_name UnlockData

@export var description:String
@export var cost:int
@export var cost_supply:Supply
@export var bonus_stat:Stats.Names
@export var bonus_value:int

func get_tooltip_text() -> String:
	var text_to_send:String = str("Increases ", Stats.display_name(bonus_stat), " by ", bonus_value)
	if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"
	return text_to_send
