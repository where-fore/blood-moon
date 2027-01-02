extends PersistentSkill

func setup() -> void:
	icon = load("res://sprites/armor.png")
	tooltip_text = "armor thing"

func activate() -> void:
	GlobalEffects.increase_multiplicative_bonus(Stats.Names.ATTACK, 100)
	print_debug("i activated the testing script")

func deactivate() -> void:
	GlobalEffects.increase_multiplicative_bonus(Stats.Names.ATTACK, -100)
	print_debug("i deactivated the testing script")
