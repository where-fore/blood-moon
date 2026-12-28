extends TextureButton
class_name CombatantButton

@export var selection_border:TextureRect
var my_combatant:CombatantData

signal selected(button_selected:CombatantButton)

var currently_selected:bool = false:
	set(value):
		if currently_selected != value:
			currently_selected = value
			selection_border.visible = value

func _ready() -> void:
	selection_border.visible = false

func _on_pressed() -> void:
	selected.emit(self)
