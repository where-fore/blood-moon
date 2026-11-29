extends Node

enum Names {HEALTH, ATTACK, ATTACK_SPEED_MULTIPLIER}
static var display_names:Array[StringName] = [
	&"Health", &"Attack", &"Attack Speed"
]

enum DurationType {PERMANENT, THIS_COMBAT, COMBATS, TURNS, SPECIAL}
static var display_duration_names:Array[StringName] = [
	&"Permanent", &"This combat", &"Combats", &"Turns", &"Special",
]
