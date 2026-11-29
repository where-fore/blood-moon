extends TextureButton

var tooltip_string:String = "Vanquish your foes"

func on_pressed() -> void:
	BasicEvents.start_combat.emit()
	modulate = Color(0.2,0.2,0.2,1)
	tooltip_text = ""

func _ready() -> void:
	GameflowEvents.start_new_combat.connect(reset_button)
	tooltip_text = tooltip_string

func reset_button() -> void:
	modulate = Color(1,1,1,1)
	tooltip_text = tooltip_string
