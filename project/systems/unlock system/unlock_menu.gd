extends VBoxContainer
class_name UnlockMenu

@export var unlock_button_scene:PackedScene
@export var unlocks_to_populate:Array[UnlockData]
@export var activation_trigger_script:GDScript
var activation_trigger:UnlockMenuActivationTrigger

signal activate_parent
signal deactivate_parent

func _ready() -> void:
	Toolbox.clear_placeholder_ui_objects(self)
	for unlock:UnlockData in unlocks_to_populate:
		create_new_button(unlock)
	
	deactivate_menu()
	
	setup_unlock_trigger()

func setup_unlock_trigger() -> void:
	if not activation_trigger_script:
		activate_menu()
		return
	
	var instance:Variant = activation_trigger_script.new()
	if not instance is UnlockMenuActivationTrigger:
		push_error("activation_trigger_script must extend UnlockMenuActivationTrigger")
		activate_menu()
		return
	
	activation_trigger = instance
	add_child(activation_trigger)
	activation_trigger.activate_menu.connect(activate_menu)
	activation_trigger.deactivate_menu.connect(deactivate_menu)
	activation_trigger.setup()

func activate_menu() -> void:
	#polish: do some sort of animation here, fade in or slide up or whatever
	#well ok probably in the parent class now
	activate_parent.emit()

func deactivate_menu() -> void:
	#polish: do some sort of animation here, fade in or slide up or whatever
	deactivate_parent.emit()

func create_new_button(unlock_data:UnlockData) -> void:
	var new_button:UnlockButton = unlock_button_scene.instantiate()
	new_button.setup(unlock_data)
	add_child(new_button)
	new_button.one_time_unlock_button_activated.connect(delete_unlock_buttion)

func delete_unlock_buttion(button_to_delete:UnlockButton) -> void:
	button_to_delete.queue_free()
