extends Node2D

@export var player_combatants:Array[UICombatant]
@export var enemy_combatants:Array[UICombatant]

func _ready() -> void:
	UiEvents.new_player_combatant.connect(setup_player_combatant_ui)
	UiEvents.new_enemy_combatant.connect(setup_enemy_combatant_ui)

func setup_player_combatant_ui(combatant:Combatant) -> void:
	setup_combatants_to_array(player_combatants, combatant)

func setup_enemy_combatant_ui(combatant:Combatant) -> void:
	setup_combatants_to_array(enemy_combatants, combatant)

func setup_combatants_to_array(ui_combatants:Array[UICombatant], new_combatant:Combatant) -> void:
	for ui:UICombatant in ui_combatants:
		setup_combatant_ui(ui, new_combatant)

func setup_combatant_ui(ui:UICombatant, combatant:Combatant) -> void:
	ui.setup(combatant)
