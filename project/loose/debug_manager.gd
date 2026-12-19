extends Node2D

@export var supply_on_1_key:Supply
@export var supply_on_2_key:Supply
@export var supply_on_3_key:Supply

func _unhandled_input(event:InputEvent) -> void:
	@warning_ignore("unsafe_property_access")
	if event is InputEventKey and event.pressed:
		var key_event:InputEventKey = event
		if key_event.keycode == KEY_F1:
			change_time_speed(-0.5)
		if key_event.keycode == KEY_F2:
			change_time_speed(0.5)
		if key_event.keycode == KEY_1:
			BasicEvents.supply_add.emit(supply_on_1_key, 50)
		if key_event.keycode == KEY_2:
			BasicEvents.supply_add.emit(supply_on_2_key, 50)
		if key_event.keycode == KEY_3:
			BasicEvents.supply_add.emit(supply_on_3_key, 50)
		if key_event.keycode == KEY_5:
			DebugEvents.begin_boss_battle.emit()

func change_time_speed(amount:float) -> void:
	GlobalSettings.combat_time_scale += amount
	var message_to_send:String = "Time Scale set to: " + str(GlobalSettings.combat_time_scale)
	BasicEvents.send_basic_message.emit(message_to_send)
