extends VBoxContainer

@export var combatant_button_base_scene:PackedScene
var my_buttons:Array[CombatantButton]

func _ready() -> void:
	Toolbox.clear_placeholder_ui_objects(self)
	
	BasicEvents.new_enemy_type.connect(accept_new_enemy)

func accept_new_enemy(combatant_to_assign:CombatantData) -> void:
	if not my_buttons:
		create_new_button(BalanceData.first_enemy_data)
	create_new_button(combatant_to_assign)

func create_new_button(combatant_to_assign:CombatantData) -> void:
	var new_button:CombatantButton = combatant_button_base_scene.instantiate()
	add_child(new_button)
	new_button.assign_combatant(combatant_to_assign)
	new_button.selected.connect(handle_button_selection)
	my_buttons.append(new_button)

func handle_button_selection(selected_button:CombatantButton) -> void:
	if not selected_button.currently_selected:
		for button:CombatantButton in my_buttons:
			if not button == selected_button:
				button.currently_selected = false
			if button == selected_button:
				button.currently_selected = true
				BasicEvents.new_enemy_chosen.emit(button.get_combatant_data())
				BasicEvents.interrupt_combat_button_pressed.emit()
