extends Node
class_name Combatant

var combatant_data:CombatantData

signal died(combatant:Combatant)

var controlled_by_player:bool = false:
	set(value):
		controlled_by_player = value
		if controlled_by_player: 
			GlobalEffects.effects_update.connect(recalculate_stats)
		else:
			GlobalEffects.effects_update.disconnect(recalculate_stats)
		recalculate_stats()

var current_max_health:int
var buff_to_max_health:int
var current_max_health_multiplier:int
var buff_to_max_health_multiplier:int
var current_sustained_damage:int:
	set(value):
		current_sustained_damage = value
		send_ui_update()

var current_attack:int
var buff_to_attack:int:
	set(value):
		buff_to_attack = value
		recalculate_stats()

var current_attack_multiplier:int
var buff_to_attack_multiplier:int:
	set(value):
		buff_to_attack_multiplier = value
		recalculate_stats()

var current_unhasted_attack_speed:float
var buff_to_unhasted_attack_speed:float:
	set(value):
		buff_to_unhasted_attack_speed = value
		recalculate_stats()

var current_attack_speed_multiplier:int
var buff_to_attack_speed_multiplier:int:
	set(value):
		buff_to_attack_speed_multiplier = value
		recalculate_stats()

var minimum_attack_speed:float = 0.1
var current_hasted_attack_speed:float:
	get():
		var with_haste:float = current_unhasted_attack_speed / ((float(current_attack_speed_multiplier))/ 100.0)
		if with_haste <= minimum_attack_speed: with_haste = minimum_attack_speed
		return with_haste

var active_in_combat:bool = false
var current_target:Combatant

var elapsed_turn_timer:float = 0:
	set(value):
		elapsed_turn_timer = value
		send_ui_update()

func setup(data_to_set:CombatantData) -> void:
	combatant_data = data_to_set
	
	if not combatant_data.base_attack: push_error("base_attack not initialized on: ", combatant_data.name)
	if not combatant_data.base_attack_multiplier: push_error("base_attack_multiplier not initialized on: ", combatant_data.name)
	if not combatant_data.base_attack_speed: push_error("base_attack_speed not initialized on: ", combatant_data.name)
	if not combatant_data.base_attack_speed_multiplier: push_error("base_attack_speed_multiplier not initialized on: ", combatant_data.name)
	if not combatant_data.base_max_health: push_error("base_max_health not initialized on: ", combatant_data.name)
	if not combatant_data.base_max_health_multiplier: push_error("base_max_health_multiplier not initialized on: ", combatant_data.name)
	
	recalculate_stats()

func _process(delta: float) -> void:
	if active_in_combat:
		if not current_target:
			push_error("trying to attack, but i have no target")
			#probably should send a signal to someone to fix this? ask combat manager to reset?
			return
		increment_turn_timer(delta)

func increment_turn_timer(delta:float) -> void:
	elapsed_turn_timer += delta * GlobalSettings.combat_time_scale
	while elapsed_turn_timer >= current_hasted_attack_speed:
		elapsed_turn_timer -= current_hasted_attack_speed
		take_turn()

func take_damage(amount:int) -> void:
	current_sustained_damage += amount
	if current_sustained_damage >= current_max_health:
		die()

func die() -> void:
	died.emit(self)
	current_sustained_damage = 0

func take_turn() -> void:
	if not current_target:
		push_error("trying to attack, but i have no target: ", name)
		return
	current_target.take_damage(calculate_damage_to_deal())

func calculate_damage_to_deal() -> int:
	var damage_to_return:int = current_attack
	
	if current_target.combatant_data.tags.has(Tags.Names.SKELETON):
		@warning_ignore("narrowing_conversion")
		damage_to_return *= GlobalEffects.damage_to_skeletons
	
	return damage_to_return

func reset_after_combat(full_reset:bool = false) -> void:
	elapsed_turn_timer = 0
	
	if not controlled_by_player or full_reset:
		current_sustained_damage = 0

func recalculate_stats() -> void:
	current_max_health = combatant_data.base_max_health + buff_to_max_health
	current_max_health_multiplier = combatant_data.base_max_health_multiplier + buff_to_max_health_multiplier
	current_attack = combatant_data.base_attack + buff_to_attack
	current_attack_multiplier = combatant_data.base_attack_multiplier + buff_to_attack_multiplier
	# note this subtracts
	current_unhasted_attack_speed = combatant_data.base_attack_speed - buff_to_unhasted_attack_speed
	current_attack_speed_multiplier = combatant_data.base_attack_speed_multiplier + buff_to_attack_speed_multiplier
	
	if controlled_by_player:
		upgrade_stats_with_global_effects()
	
	@warning_ignore("integer_division")
	current_max_health *= current_max_health_multiplier / 100
	@warning_ignore("integer_division")
	current_attack *= current_attack_multiplier / 100
	
	if current_unhasted_attack_speed <= minimum_attack_speed:
		current_unhasted_attack_speed = minimum_attack_speed
	
	send_ui_update()

func upgrade_stats_with_global_effects() -> void:
	for stat:Stats.Names in GlobalEffects.additive_stat_dictionary:
		var value:int = GlobalEffects.additive_stat_dictionary[stat]
		match stat:
			Stats.Names.HEALTH: current_max_health += value
			Stats.Names.ATTACK: current_attack += value
	
	for stat:Stats.Names in GlobalEffects.multiplicative_stat_dictionary:
		var value:int = GlobalEffects.multiplicative_stat_dictionary[stat]
		match stat:
			Stats.Names.HEALTH: current_max_health_multiplier += value
			Stats.Names.ATTACK: current_attack_multiplier += value
			Stats.Names.ATTACK_SPEED: current_attack_speed_multiplier += value
	
	#note subtraction
	current_unhasted_attack_speed -= GlobalEffects.attack_speed_flat_bonus

func send_ui_update() -> void:
	UiEvents.combatant_ui_update.emit(self)

func get_reward_for_defeat() -> void:
	if not combatant_data.gives_basic_rewards:
		if combatant_data.rewards: push_error("was told not to give a reward, but was supplied a reward to give? perhaps a mistake? on: ", name)
	
	
	if combatant_data.gives_basic_rewards:
		if not combatant_data.rewards: push_error("was told to give a reward for defeating, but was not supplied a suitable reward dictionary. on: ", name)
		
		for reward_supply:Supply in combatant_data.rewards:
			if not combatant_data.rewards[reward_supply]: push_error("was told to give a reward for defeating, but was not supplied a suitable value for that reward. on: ", name)
			
			BasicEvents.supply_add.emit(reward_supply, combatant_data.rewards[reward_supply])

	if combatant_data.gives_scripted_reward:
		if not combatant_data.reward_script: push_error("was told to give a scripted reward, but was not supplied a script. on: ", name)
		
		var instance:RewardScript = Toolbox.run_custom_script(combatant_data.reward_script)
		instance.activate()
