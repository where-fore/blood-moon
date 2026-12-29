extends TextureButton
class_name SkillTreeButton

var disabled_color:Color = Color(0.5, 0.5, 0.5, 1)
var enabled_color:Color = Color(1, 1, 1, 1)

signal skill_selected(button:SkillTreeButton)

var enabled:bool = false

@export var skill_functionality:GDScript
var functionality_instance:PersistentSkill

func _ready() -> void:
	disable_skill()
	
	tooltip_text = "Not Implemented Yet"
	
	if skill_functionality:
		functionality_instance = Toolbox.run_custom_script(skill_functionality)
		functionality_instance.setup()
		#print_debug(functionality_instance.tooltip_text)
		tooltip_text = functionality_instance.tooltip_text
		texture_normal = functionality_instance.icon

func enable_skill() -> void:
	enabled = true
	modulate = enabled_color
	#functionality_instance.activate()

func disable_skill() -> void:
	enabled = false
	modulate = disabled_color
	#functionality_instance.deactivate()

func _on_pressed() -> void:
	skill_selected.emit(self)
