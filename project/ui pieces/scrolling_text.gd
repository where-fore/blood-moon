extends Node
class_name TextScroll

@export var label_to_scroll:RichTextLabel

@export var typewriter_characters_per_second:int = 16

@export var fades_away:bool = true
@export var delay_before_fading:float = 1.5
@export var fade_duration:float = 3

var current_text_uncovering_tween:Tween
var current_visibility_tween:Tween

signal ready_to_hide

func refresh_with_new_text(new_text:String) -> void:
	label_to_scroll.text = new_text
	await _scroll_text()


func _ready() -> void:
	label_to_scroll.visibility_changed.connect(_check_to_scroll_text)
	
	await _scroll_text()

func _check_to_scroll_text() -> void:
	if label_to_scroll.visible == true: await _scroll_text()

func _scroll_text() -> void:
	_stop_text_scroll()
	_stop_text_fade()
	
	var total_characters:int = label_to_scroll.get_total_character_count()
	var duration:float = float(total_characters) / float(typewriter_characters_per_second)
	
	
	current_text_uncovering_tween = create_tween()
	current_text_uncovering_tween.tween_property(label_to_scroll, "visible_characters", total_characters, duration)
	
	await current_text_uncovering_tween.finished
	
	if fades_away:
		await get_tree().create_timer(delay_before_fading).timeout
		await _fade_text()
	
	ready_to_hide.emit()

func _fade_text() -> void:
	current_visibility_tween = create_tween()
	current_visibility_tween.set_trans(Tween.TRANS_QUINT)
	current_visibility_tween.set_ease(Tween.EASE_IN)
	current_visibility_tween.tween_property(label_to_scroll, "modulate", Color(0,0,0,0), fade_duration)
	await current_visibility_tween.finished

func _stop_text_fade() -> void:
	if current_visibility_tween:
		current_visibility_tween.stop()
	label_to_scroll.modulate = Color(1,1,1,1)

func _stop_text_scroll() -> void:
	if current_text_uncovering_tween:
		current_text_uncovering_tween.stop()
	label_to_scroll.visible_characters = 0
