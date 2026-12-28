extends Node

@export var combatant_base_scene:PackedScene
var player_combatant_data:CombatantData
var enemy_combatant_data:CombatantData
var player_combatant:Combatant
var enemy_combatant:Combatant
var combatants:Array[Combatant]

var in_a_lethal_fight:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	BasicEvents.ui_update.emit()
	BasicEvents.start_combat.connect(start_combat)
	BasicEvents.new_enemy_chosen.connect(queue_new_enemy_base)
	GameflowEvents.interrupt_combat.connect(end_combat_from_interruption)
	GameflowEvents.clean_up_old_combat.connect(prepare_combat)
	GameflowEvents.prepare_boss_battle.connect(begin_out_of_time_boss_battle)
	
	enemy_combatant_data = BalanceData.first_enemy_data
	player_combatant_data = BalanceData.player_base_data
	
	call_deferred("prepare_combat")

func prepare_combat() -> void:
	var player_prepped:bool = false
	var enemy_prepped:bool = false
	for combatant:Combatant in combatants:
		if combatant.controlled_by_player: player_prepped = true
		elif not combatant.controlled_by_player: enemy_prepped = true
	
	if not player_prepped:
		player_combatant = create_combatant(player_combatant_data)
		player_combatant.controlled_by_player = true
		combatants.append(player_combatant)
		UiEvents.new_player_combatant.emit(player_combatant)
	if not enemy_prepped:
		enemy_combatant = create_combatant(enemy_combatant_data)
		combatants.append(enemy_combatant)
		UiEvents.new_enemy_combatant.emit(enemy_combatant)
	
	player_combatant.current_target = enemy_combatant
	enemy_combatant.current_target = player_combatant

func create_combatant(combatant_data:CombatantData) -> Combatant:
	#should probably do some type checking in here or other validation?
	var new_combatant:Combatant = combatant_base_scene.instantiate()
	add_child(new_combatant)
	new_combatant.setup(combatant_data)
	new_combatant.died.connect(end_combat_from_death)
	return new_combatant

func start_combat() -> void:
	for combatant:Combatant in combatants:
		combatant.active_in_combat = true

func end_combat_from_interruption() -> void:
	stop_combat()
	if enemy_combatant: remove_combatant_from_memory(enemy_combatant)
	reset_combatants()

func end_combat_from_death(dead_combatant:Combatant) -> void:
	stop_combat()
	
	if dead_combatant.controlled_by_player:
		if in_a_lethal_fight:
			GameflowEvents.player_died_in_lethal_combat.emit()
		else:
			pass
	else:
		dead_combatant.get_reward_for_defeat()
		remove_combatant_from_memory(dead_combatant)
	
	reset_combatants()

func remove_combatant_from_memory(combatant:Combatant) -> void:
		combatants.erase(combatant)
		combatant.queue_free()

func queue_new_enemy_base(new_enemy_data:CombatantData) -> void:
	enemy_combatant_data = new_enemy_data
	end_combat_from_interruption()

func stop_combat() -> void:
	for combatant:Combatant in combatants:
		combatant.active_in_combat = false

func reset_combatants(full_reset:bool = false) -> void:
	for combatant:Combatant in combatants:
		combatant.reset_after_combat(full_reset)

func begin_out_of_time_boss_battle() -> void:
	prepare_boss_battle(BalanceData.end_of_time_boss)

func prepare_boss_battle(boss_enemy_data:CombatantData) -> void:
	enemy_combatant_data = boss_enemy_data
	
	stop_combat()
	
	for combatant:Combatant in combatants:
		if not combatant.controlled_by_player:
			remove_combatant_from_memory(combatant)
	
	reset_combatants(true)
	
	prepare_combat()
	
	in_a_lethal_fight = true
	
	GameflowEvents.begin_boss_battle.emit()
