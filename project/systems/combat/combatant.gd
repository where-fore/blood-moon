extends Node
class_name Combatant

@export_category("Base Logic")
@export var starting_max_health:int
@export var starting_attack:int
@export var base_attack_speed:float
@export var base_attack_speed_multiplier:int
@export var portrait:Texture
@export var tags:Array[Tags.Names]
@export_category("Reward Logic")
@export var gives_basic_rewards:bool = true
@export var rewards:Dictionary[Supply, int]
@export_category("Scripted Reward Logic")
@export var gives_scripted_reward:bool = false
@export var reward_script:GDScript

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
var current_sustained_damage:int:
	set(value):
		current_sustained_damage = value
		send_ui_update()
var current_attack:int
var current_base_attack_speed:float
var current_attack_speed_multiplier:int
var current_attack_speed:float:
	get(): return current_base_attack_speed / ((100.0 + float(current_attack_speed_multiplier))/ 100.0)

var active_in_combat:bool = false
var current_target:Combatant

var elapsed_turn_timer:float = 0:
	set(value):
		elapsed_turn_timer = value
		send_ui_update()

func _ready() -> void:
	if not starting_max_health: push_error("starting_max_health not initialized on: ", name)
	if not starting_attack: push_error("starting_attack not initialized on: ", name)
	if not base_attack_speed: push_error("starting_turn_cooldown not initialized on: ", name)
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
	while elapsed_turn_timer >= current_attack_speed:
		elapsed_turn_timer -= current_attack_speed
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
	
	if current_target.tags.has(Tags.Names.SKELETON):
		@warning_ignore("narrowing_conversion")
		damage_to_return *= GlobalEffects.damage_to_skeletons
	
	return damage_to_return

func reset_after_combat(full_reset:bool = false) -> void:
	elapsed_turn_timer = 0
	
	if not controlled_by_player or full_reset:
		current_sustained_damage = 0

func upgrade_over_time() -> void:
	var multiplier:int = 7
	current_max_health += randi_range(5,10) * multiplier
	current_attack += randi_range(1,2) * multiplier
	current_attack_speed_multiplier += randi_range(1,2) * multiplier

func recalculate_stats() -> void:
	current_max_health = starting_max_health
	current_attack = starting_attack
	current_base_attack_speed = base_attack_speed
	current_attack_speed_multiplier = base_attack_speed_multiplier
	
	if controlled_by_player: upgrade_stats_with_global_additive()
	
	send_ui_update()

func upgrade_stats_with_global_additive() -> void:
	for stat:Stats.Names in GlobalEffects.additive_stat_dictionary:
		var value:int = GlobalEffects.additive_stat_dictionary[stat]
		match stat:
			Stats.Names.HEALTH: current_max_health += value
			Stats.Names.ATTACK: current_attack += value
			Stats.Names.ATTACK_SPEED_MULTIPLIER: current_attack_speed_multiplier += value

func send_ui_update() -> void:
	UiEvents.combatant_ui_update.emit(self)

func get_reward_for_defeat() -> void:
	if not gives_basic_rewards:
		if rewards: push_error("was told not to give a reward, but was supplied a reward to give? perhaps a mistake? on: ", name)
	
	
	if gives_basic_rewards:
		if not rewards: push_error("was told to give a reward for defeating, but was not supplied a suitable reward dictionary. on: ", name)
		
		for reward_supply:Supply in rewards:
			if not rewards[reward_supply]: push_error("was told to give a reward for defeating, but was not supplied a suitable value for that reward. on: ", name)
			
			BasicEvents.supply_add.emit(reward_supply, rewards[reward_supply])

	if gives_scripted_reward:
		if not reward_script: push_error("was told to give a scripted reward, but was not supplied a script. on: ", name)
		
		var instance:RewardScript = Toolbox.run_custom_script(reward_script)
		instance.activate()
