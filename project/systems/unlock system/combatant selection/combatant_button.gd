extends TextureButton
class_name CombatantButton

@export var selection_border:TextureRect
var _my_combatant:CombatantData

signal selected(button_selected:CombatantButton)

var currently_selected:bool = false:
	set(value):
		if currently_selected != value:
			currently_selected = value
			selection_border.visible = value

func _ready() -> void:
	selection_border.visible = false

func assign_combatant(data:CombatantData) -> void:
	_my_combatant = data
	texture_normal = _my_combatant.portrait
	tooltip_text = _my_combatant.name

func get_combatant_data() -> CombatantData:
	return _my_combatant

func _on_pressed() -> void:
	selected.emit(self)
