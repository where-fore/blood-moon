extends PanelContainer
class_name UnlockButton

@export var description_label:Label
@export var cost_label:Label
@export var button:TextureButton
var unlock_data:UnlockData

var activateable:bool = false

signal one_time_unlock_button_activated(unlock_button:UnlockButton)

func setup(new_unlock_data:UnlockData) -> void:
	unlock_data = new_unlock_data
	
	unlock_data.one_time_unlock_activated.connect(send_one_time_signal)
	
	visible = false
	unlock_data.avail_to_player.connect(make_available)
	unlock_data.check_if_available()
	
	update_display()
	
	UiEvents.supply_updated.connect(check_if_activateable)
	
	fade_out()

func check_if_activateable(supply_updated:Supply) -> void:
	if supply_updated == unlock_data.cost_supply:
		if Economy.can_afford(supply_updated, unlock_data.cost_value):
			if not activateable: fade_in()
		else:
			if activateable: fade_out()

func fade_out() -> void:
	modulate = Color(0.2, 0.2, 0.2, 1)
	activateable = false

func fade_in() -> void:
	modulate = Color(1, 1, 1, 1)
	activateable = true

func update_display() -> void:
	description_label.text = unlock_data.description
	cost_label.text = str(unlock_data.cost_value)
	button.texture_normal = unlock_data.cost_supply.icon
	
	tooltip_text = unlock_data.get_unlock_tooltip_text()
	button.tooltip_text = unlock_data.get_cost_tooltip_text()
	
	check_if_activateable(unlock_data.cost_supply)

func _on_texture_button_pressed() -> void:
	if Economy.can_afford(unlock_data.cost_supply, unlock_data.cost_value):
		unlock_data.activate_unlock()
		update_display()

func send_one_time_signal() -> void:
	one_time_unlock_button_activated.emit(self)

func make_available() -> void:
	visible = true
