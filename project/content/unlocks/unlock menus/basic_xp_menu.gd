extends UnlockMenuActivationTrigger

func setup() -> void:
	pass #usually signals get connected here

func _unhandled_input(event: InputEvent) -> void:
	@warning_ignore("unsafe_property_access")
	if event is InputEventKey and event.pressed:
		@warning_ignore("unsafe_property_access")
		if event.keycode == KEY_1:
			activate_menu.emit()
		@warning_ignore("unsafe_property_access")
		if event.keycode == KEY_2:
			deactivate_menu.emit()
