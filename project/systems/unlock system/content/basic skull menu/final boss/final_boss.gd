extends UnlockScript

func activate() -> void:
	GameflowEvents.prepare_boss_battle.emit()

func get_custom_tooltip() -> String:
	return "Challenge the progenitor, to once and for all end this plague."
