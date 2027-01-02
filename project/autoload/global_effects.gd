extends Node

signal effects_update

var experience_per_kill_multiplier:float = 1.0
var damage_to_skeletons:float = 1.0

var additive_stat_dictionary:Dictionary[Stats.Names, int]
var multiplicative_stat_dictionary:Dictionary[Stats.Names, int]
var attack_speed_flat_bonus:float

func increase_additive_bonus(stat:Stats.Names, value:int) -> void:
	if stat == Stats.Names.ATTACK_SPEED:
		push_error("tried to add an int to attack speed which needs a float. use function increase_attack_speed_flat")
		return
	
	if additive_stat_dictionary.has(stat):
		additive_stat_dictionary[stat] += value
	else:
		additive_stat_dictionary[stat] = value
	effects_update.emit()

func increase_multiplicative_bonus(stat:Stats.Names, value:int) -> void:
	if multiplicative_stat_dictionary.has(stat):
		multiplicative_stat_dictionary[stat] += value
	else:
		multiplicative_stat_dictionary[stat] = value
	effects_update.emit()

func increase_attack_speed_flat(value:float) -> void:
	attack_speed_flat_bonus += value
	effects_update.emit()
