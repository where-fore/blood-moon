extends Node2D

func _ready() -> void:
	UiEvents.death_animation_finished.connect(ready_to_unlock_combat)
	UiEvents.death_animation_filled.connect(ready_to_rotate_combatants)

func ready_to_rotate_combatants() -> void:
	GameflowEvents.clean_up_old_combat.emit()

func ready_to_unlock_combat() -> void:
	GameflowEvents.start_new_combat.emit()
