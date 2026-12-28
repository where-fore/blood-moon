extends UnlockScript

var new_enemy:CombatantData = preload("res://systems/unlock system/content/basic skull menu/stronger enemy/stronger_enemy_data.tres")

func activate() -> void:
	BasicEvents.new_enemy_type.emit(new_enemy)

func get_custom_tooltip() -> String:
	return "Pick on someone your own size."
