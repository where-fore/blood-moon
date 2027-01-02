extends HBoxContainer

var my_buttons:Array[SkillTreeButton]

func _ready() -> void:
	for child:Node in get_children():
		if child is SkillTreeButton:
			var button:SkillTreeButton = child
			my_buttons.append(button)
			button.skill_selected.connect(skill_button_selected)

func skill_button_selected(button_selected:SkillTreeButton) -> void:
	for button:SkillTreeButton in my_buttons:
		if button == button_selected:
			if not button.enabled: button_selected.enable_skill()
			elif button.enabled: button_selected.disable_skill()
		else:
			if button.enabled: button.disable_skill()
