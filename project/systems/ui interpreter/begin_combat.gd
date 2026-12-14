extends TextureButton

var tooltip_string:String = "Vanquish your foes"

func _ready() -> void:
	GameflowEvents.start_new_combat.connect(activate_button)
	activate_button()

func on_pressed() -> void:
	BasicEvents.start_combat.emit()
	BasicEvents.time_step_passed.emit()
	deactivate_button()

func deactivate_button() -> void:
	disabled = true
	modulate = Color(0.2,0.2,0.2,1)
	tooltip_text = ""

func activate_button() -> void:
	disabled = false
	modulate = Color(1,1,1,1)
	tooltip_text = tooltip_string
