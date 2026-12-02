extends Node
class_name UnlockMenuActivationTrigger

@warning_ignore_start("unused_signal")
signal activate_menu
signal deactivate_menu
@warning_ignore_restore("unused_signal")

func setup() -> void:
	print_stack()
	push_error("setup function not overriden by inherited script")
