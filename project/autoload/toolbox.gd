extends Node

func clear_placeholder_ui_objects(control_to_purge:Control) -> void:
	for child_control:Control in control_to_purge.get_children():
		child_control.queue_free()

func run_custom_script(script:GDScript) -> Variant:
	if not script:
		return
	if not script.can_instantiate():
		return

	return script.new()
