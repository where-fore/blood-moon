extends TextureButton
class_name SkillTreeButton

var disabled_color:Color = Color(0.5, 0.5, 0.5, 1)
var enabled_color:Color = Color(1, 1, 1, 1)

signal skill_selected(button:SkillTreeButton)

var enabled:bool = false

func _ready() -> void:
	disable_skill()
	
	tooltip_text = "Not Implemented Yet"

func enable_skill() -> void:
	enabled = true
	modulate = enabled_color

func disable_skill() -> void:
	enabled = false
	modulate = disabled_color

func _on_pressed() -> void:
	skill_selected.emit(self)
