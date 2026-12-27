extends Node
class_name TextScroll

@export var label_to_scroll:RichTextLabel

@export var typewriter_characters_per_second:int = 16

@export var fades_away:bool = true
#@export var delay_before_fading:float = 1.5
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
		#await get_tree().create_timer(delay_before_fading).timeout
		#this was not easily skipped with the skipping functions below
		await _fade_text()
	
	ready_to_hide.emit()

func _fade_text() -> void:
	current_visibility_tween = create_tween()
	current_visibility_tween.set_trans(Tween.TRANS_EXPO)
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

func _skip_to_end_of_scroll() -> bool:
	if not current_text_uncovering_tween or not current_text_uncovering_tween.is_valid(): return true
	
	current_text_uncovering_tween.pause()
	
	while current_text_uncovering_tween.custom_step(999.0):
		#some bullshit that means it steps forward 999 seconds and if that's not enough, do it again
		#this makes it skip to the end of the tween and shoot the finished signal, and end at the correct property
		#why this isn't a built in function i have no idea
		pass
	
	return false

func _skip_to_end_of_fade() -> bool:
	if not current_visibility_tween or not current_visibility_tween.is_valid(): return true
	
	current_visibility_tween.pause()
	
	while current_visibility_tween.custom_step(999.0):
		#some bullshit that means it steps forward 999 seconds and if that's not enough, do it again
		#this makes it skip to the end of the tween and shoot the finished signal, and end at the correct property
		#why this isn't a built in function i have no idea
		pass
	
	return false

func _unhandled_key_input(event: InputEvent) -> void:
	@warning_ignore("unsafe_property_access")
	if event is InputEventKey and event.pressed:
		@warning_ignore("unsafe_property_access")
		if event.keycode == KEY_SPACE:
			var text_fully_revealed:bool = _skip_to_end_of_scroll()
			if text_fully_revealed: _skip_to_end_of_fade()
