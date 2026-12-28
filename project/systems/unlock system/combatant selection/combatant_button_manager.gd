extends VBoxContainer

@export var combatant_button_base_scene:PackedScene
var my_buttons:Array[CombatantButton]

func _ready() -> void:
	Toolbox.clear_placeholder_ui_objects(self)
	create_new_button()
	create_new_button()
	create_new_button()

func create_new_button() -> void:#combatant_to_assign:PackedScene) -> void:
	var new_button:CombatantButton = combatant_button_base_scene.instantiate()
	add_child(new_button)
	#new_button.my_combatant = combatant_to_assign
	new_button.selected.connect(handle_button_selection)
	my_buttons.append(new_button)

func handle_button_selection(selected_button:CombatantButton) -> void:
	if not selected_button.currently_selected:
		for button:CombatantButton in my_buttons:
			if not button == selected_button:
				button.currently_selected = false
			if button == selected_button:
				button.currently_selected = true
				#emit signal to do the thing
