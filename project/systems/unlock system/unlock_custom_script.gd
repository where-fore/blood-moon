extends Resource
class_name UnlockScript

func activate() -> void:
	print_stack()
	push_error("activate function not overriden by inherited script")

func get_custom_tooltip() -> String:
	return "ERROR: tooltip not provided by inherited script"
