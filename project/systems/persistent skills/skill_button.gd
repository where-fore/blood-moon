extends TextureButton
class_name SkillTreeButton

var disabled_color:Color = Color(0.5, 0.5, 0.5, 1)
var enabled_color:Color = Color(1, 1, 1, 1)

signal skill_selected(button:SkillTreeButton)

var enabled:bool = false

@export var skill_functionality:GDScript
var functionality_instance:PersistentSkill

func _ready() -> void:
	visually_disable()
	
	tooltip_text = "Not Implemented Yet"
	
	if skill_functionality:
		functionality_instance = Toolbox.run_custom_script(skill_functionality)
		functionality_instance.setup()
		tooltip_text = functionality_instance.tooltip_text
		texture_normal = functionality_instance.icon

func enable_skill() -> void:
	visually_enable()
	if skill_functionality: functionality_instance.activate()

func disable_skill() -> void:
	visually_disable()
	if skill_functionality: functionality_instance.deactivate()

func visually_enable() -> void:
	enabled = true
	modulate = enabled_color

func visually_disable() -> void:
	enabled = false
	modulate = disabled_color

func _on_pressed() -> void:
	skill_selected.emit(self)
