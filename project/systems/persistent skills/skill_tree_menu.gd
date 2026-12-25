extends Panel
class_name SkillTreeMenu

@export var backdrop:TextureRect
var backdrop_final_colour:Color
@export var skill_row_array:Array[Control]
@export var continue_button_parent:Control
@export var continue_button:TextureButton

signal continue_button_pressed

func _ready() -> void:
	backdrop_final_colour = backdrop.modulate
	full_colour_backdrop()
	
	hide_rows()
	hide_continue_button()

func fade_in() -> void:
	var rows_to_fade_in:int = skill_row_array.size()
	var seconds_to_fade_in:float = 2 * rows_to_fade_in
	
	var backdrop_tween:Tween = create_tween()
	backdrop_tween.tween_property(backdrop, "modulate", backdrop_final_colour, 2 * seconds_to_fade_in)
	
	var current_row:int = 0
	while current_row < skill_row_array.size():
		var rows_tween:Tween = create_tween()
		rows_tween.set_trans(Tween.TRANS_QUAD)
		rows_tween.tween_property(skill_row_array[current_row], "modulate", Color(1,1,1,1), seconds_to_fade_in/rows_to_fade_in)
		await rows_tween.finished
		current_row += 1
	
	var continue_button_tween:Tween = create_tween()
	continue_button_tween.set_trans(Tween.TRANS_CIRC)
	continue_button_tween.tween_property(continue_button_parent, "modulate", Color(1,1,1,1), 1)
	await continue_button_tween.finished
	continue_button.disabled = false

func hide_rows() -> void:
	for row:Control in skill_row_array:
		row.modulate = Color(1,1,1,0)

func hide_continue_button() -> void:
	continue_button_parent.modulate = Color(1,1,1,0)
	continue_button.disabled = true

func full_colour_backdrop() -> void:
	backdrop.modulate = Color(1,1,1,1)

func _on_continue_button_pressed() -> void:
	continue_button_pressed.emit()
	print_debug("should return to main game here")
