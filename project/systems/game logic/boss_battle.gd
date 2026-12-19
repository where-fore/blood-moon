extends Control

func _ready() -> void:
	visible = false
	GameflowEvents.begin_boss_battle.connect(show_screen)

func show_screen() -> void:
	visible = true
