extends Control

func _ready() -> void:
	visible = false
	GameflowEvents.begin_boss_battle.connect(show_screen)
	GameflowEvents.player_died_in_lethal_combat.connect(hide_screen)

func show_screen() -> void:
	visible = true

func hide_screen() -> void:
	await get_tree().create_timer(3).timeout
	visible = false
