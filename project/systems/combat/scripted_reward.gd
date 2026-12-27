extends Resource
class_name RewardScript

func activate() -> void:
	print_stack()
	push_error("activate function not overriden by inherited script")
