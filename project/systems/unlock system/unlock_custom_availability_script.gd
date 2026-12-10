extends Resource
class_name UnlockScriptAvailability

@warning_ignore("unused_signal")
signal available_now

func setup_signals() -> void:
	print_stack()
	push_error("activate function not overriden by inherited script")
