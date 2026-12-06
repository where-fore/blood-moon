extends UnlockScript

func activate() -> void:
	GlobalEffects.experience_per_kill_multiplier += 1.0
	BasicEvents.won_game.emit()

func get_custom_tooltip() -> String:
	return "Increase experience gained by 100%"
