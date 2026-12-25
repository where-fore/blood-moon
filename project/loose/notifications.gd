extends Control

@export var text_scroller:TextScroll

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	BasicEvents.send_basic_message.connect(send_notification)
	text_scroller.ready_to_hide.connect(hide_display)

func send_notification(text:String) -> void:
	visible = true
	await text_scroller.refresh_with_new_text(text)

func hide_display() -> void:
	visible = false
