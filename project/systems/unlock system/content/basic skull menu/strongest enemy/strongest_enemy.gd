extends UnlockScript

var new_enemy:PackedScene = preload("res://systems/unlock system/content/basic skull menu/strongest enemy/strongest_enemy.tscn")

func activate() -> void:
	BasicEvents.new_enemy_type.emit(new_enemy)

func get_custom_tooltip() -> String:
	return "Challenge titans."
