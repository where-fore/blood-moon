extends Resource
class_name PersistentSkill

var icon:Texture
var tooltip_text:String

func setup() -> void:
	print_stack()
	push_error("setup function not overriden by inherited script")

func activate() -> void:
	print_stack()
	push_error("activate function not overriden by inherited script")

func deactivate() -> void:
	print_stack()
	push_error("deactivate function not overriden by inherited script")
