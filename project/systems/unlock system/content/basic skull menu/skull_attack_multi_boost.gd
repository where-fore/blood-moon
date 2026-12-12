extends UnlockScript

func activate() -> void:
	GlobalEffects.damage_to_skeletons += 0.20

func get_custom_tooltip() -> String:
	return "Increase damage to skeletons by 20%"
