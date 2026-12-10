extends Resource
class_name UnlockData

@export var description:String
@export var cost_supply:Supply
@export var cost_value:int


@export_group("Custom Script before available?")
@export var uses_custom_availability_script:bool = false
@export var custom_availability_script:GDScript

@export_group("Custom Script on Activation?")
@export var uses_custom_activation_script:bool = false
@export var custom_activation_script:GDScript

@export_group("Adds Global Stats?")
@export var adds_global_stats:bool = false
@export var bonus_stat:Stats.Names
@export var bonus_value:int

@export_group("One Time Unlock?")
@export var one_time_unlock:bool = false

@export_group("Cost Increase?")
@export var cost_increases:bool = false
enum CostIncreaseType {NONE, EXPONENTIAL, LINEAR}
@export var cost_increase_method:CostIncreaseType
@export var exponent:float
@export var linear_step_size:int

signal one_time_unlock_activated
signal avail_to_player
var _availability_checker:UnlockScriptAvailability


func validate() -> void:
	#run this from the unlock menu when populating
	#there isn't a _ready() since this is just a piece of data, not a node
	push_error("some of the exports weren't set up correctly")

func activate_unlock() -> void:
	Economy.remove_supply(cost_supply, cost_value)
	
	if uses_custom_activation_script:
		run_custom_script()
	
	if adds_global_stats:
		GlobalEffects.increase_additive_bonus(bonus_stat, bonus_value)
	
	if cost_increases:
		increase_cost()
	
	if one_time_unlock:
		one_time_unlock_activated.emit()

func check_if_available() -> void:
	if uses_custom_availability_script:
		_availability_checker = instantiate_script(custom_availability_script)
		_availability_checker.setup_signals()
		_availability_checker.available_now.connect(send_availability_signal)
	
	else: avail_to_player.emit()

func send_availability_signal() -> void:
	avail_to_player.emit()

func run_custom_script() -> void:
	var instance:UnlockScript = instantiate_script(custom_activation_script)
	instance.activate()
	#note it doesn't stick around after this, it fires and deletes
	#can save to a variable like availability_checker if wanted

func instantiate_script(script:GDScript) -> Variant:
	if not script:
		return
	if not script.can_instantiate():
		return

	return script.new()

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
	var text_to_send:String = ""
	
	if custom_activation_script:
		text_to_send = get_custom_script_tooltip()
		
	if adds_global_stats:
		text_to_send = str("Increases ", Stats.display_names[bonus_stat], " by ", bonus_value)
		if bonus_stat == Stats.Names.ATTACK_SPEED_MULTIPLIER: text_to_send += "%"
	
	return text_to_send

func get_cost_tooltip_text() -> String:
	var text_to_send:String = str("Costs ", cost_value, " ", SupplyNames.display_names[cost_supply.name])
	return text_to_send

func get_custom_script_tooltip() -> String:
	var instance:UnlockScript = instantiate_script(custom_activation_script)
	if not instance:
		return ""
	else:
		return instance.get_custom_tooltip()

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
