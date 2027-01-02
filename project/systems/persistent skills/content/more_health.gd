extends PersistentSkill

func setup() -> void:
	icon = load("res://sprites/heart.png")
	tooltip_text = str("Increase ", Stats.display_names[bonus_stat], " by ", bonus, "%")

var bonus_stat:Stats.Names = Stats.Names.HEALTH
var bonus:int = 200

func activate() -> void:
	GlobalEffects.increase_multiplicative_bonus(bonus_stat, bonus)

func deactivate() -> void:
	GlobalEffects.increase_multiplicative_bonus(bonus_stat, -1* bonus)
