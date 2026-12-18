extends HBoxContainer

var my_buttons:Array[SkillTreeButton]

func _ready() -> void:
	for child:Node in get_children():
		if child is SkillTreeButton:
			var button:SkillTreeButton = child
			my_buttons.append(button)
			button.skill_selected.connect(skill_button_selected)

func skill_button_selected(button_selected:SkillTreeButton) -> void:
	var enable_after_reset:bool = !button_selected.enabled
	
	for button:SkillTreeButton in my_buttons:
		button.disable_skill()
	
	if enable_after_reset: button_selected.enable_skill()
