extends UnlockScript

func activate() -> void:
	BasicEvents.won_game.emit()

func get_custom_tooltip() -> String:
	return "Solve the weaknesses of all your foes to save your world."
