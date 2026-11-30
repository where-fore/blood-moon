extends Resource
class_name UnlockData

@export var description:String
@export var cost_supply:Supply
@export var cost_value:int

@export_group("Custom Script?")
@export var uses_custom_script:bool = false
@export var custom_script:UnlockScript

@export_group("Adds Global Stats?")
@export var adds_global_stats:bool = false
@export var bonus_stat:Stats.Names
@export var bonus_value:int

@export_group("Cost Increase?")
@export var cost_increases:bool = false
enum CostIncreaseType {NONE, EXPONENTIAL, LINEAR}
@export var cost_increase_method:CostIncreaseType
@export var exponent:float
@export var linear_step_size:int

func activate_unlock() -> void:
	Economy.remove_supply(cost_supply, cost_value)
	
	if uses_custom_script:
		custom_script.activate()
	
	if adds_global_stats:
		GlobalEffects.increase_additive_bonus(bonus_stat, bonus_value)
	
	if cost_increases:
		increase_cost()

func increase_cost() -> void:
	if not check_initialized_values():
		return
	
	if cost_increase_method == CostIncreaseType.NONE:
		return
	
	if cost_increase_method == CostIncreaseType.EXPONENTIAL:
		var decimal_scaler:int = 100
		var exponent_multiplier:int = int(exponent * decimal_scaler)
		cost_value *= exponent_multiplier
		cost_value /= decimal_scaler
	
	if cost_increase_method == CostIncreaseType.LINEAR:
		cost_value += linear_step_size

func get_unlock_tooltip_text() -> String:
	var text_to_send:String = str("Increases ", Stats.display_names[bonus_stat], " by ", bonus_value)
	if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"
	return text_to_send

func get_cost_tooltip_text() -> String:
	var text_to_send:String = str("Costs ", cost_value, " ", SupplyNames.display_names[cost_supply.name])
	return text_to_send

func check_initialized_values() -> bool:
	match cost_increase_method:
		CostIncreaseType.NONE: pass
		CostIncreaseType.EXPONENTIAL: if exponent <= 1:
			push_error("unlock: \"", description, "\" was set to exponential growth, but was given the exponent: ", exponent)
			return false
		CostIncreaseType.LINEAR: if linear_step_size <= 0:
			push_error("unlock: ", description, " was set to linear growth, but was given the step size: ", linear_step_size)
			return false
	return true
