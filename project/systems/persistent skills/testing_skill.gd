extends PersistentSkill


func setup() -> void:
	icon = load("res://sprites/armor.png")
	tooltip_text = "armor thing"

func activate() -> void:
	print_debug("i activated the testing script")

func deactivate() -> void:
	print_debug("i deactivated the testing script")
