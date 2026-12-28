extends Node

@export var full_screen_text:FullScreenText
@export var skill_tree_parent:SkillTreeParent

func _ready() -> void:
	UiEvents.death_animation_finished.connect(ready_to_unlock_combat)
	UiEvents.death_animation_filled.connect(ready_to_rotate_combatants)
	BasicEvents.interrupt_combat_button_pressed.connect(interrupt_combat)
	GameflowEvents.player_died_in_lethal_combat.connect(player_death_to_prestige_tree)
	GameflowEvents.player_done_with_prestige_tree.connect(reset_for_prestige)
	GameflowEvents.player_beat_final_boss.connect(player_beat_final_boss)

func ready_to_rotate_combatants() -> void:
	GameflowEvents.clean_up_old_combat.emit()

func ready_to_unlock_combat() -> void:
	GameflowEvents.start_new_combat.emit()

func interrupt_combat() -> void:
	GameflowEvents.interrupt_combat.emit()
	ready_to_rotate_combatants()
	ready_to_unlock_combat()

func player_death_to_prestige_tree() -> void:
	await full_screen_text.died_in_combat()
	full_screen_text.hide_screen()
	
	await skill_tree_parent.show_skill_tree()

func reset_for_prestige() -> void:
	print_debug("should reset things for prestige here")

func player_beat_final_boss() -> void:
	await full_screen_text.won_game()
