extends Node

signal effects_update

var experience_per_kill_multiplier:float = 1.0
var damage_to_skeletons:float = 1.0

var additive_stat_dictionary:Dictionary[Stats.Names, int]

func increase_additive_bonus(stat:Stats.Names, value:int) -> void:
	if additive_stat_dictionary.has(stat):
		additive_stat_dictionary[stat] += value
	else:
		additive_stat_dictionary[stat] = value
	effects_update.emit()
