extends CanvasLayer

@export var message_label_container:Control
@export var message_label_scene:PackedScene

var message_screen_time:float = 2.0
#could have this be a factor which multiplies by the message character length

func _ready() -> void:
	Toolbox.clear_placeholder_ui_objects(message_label_container)
	visible = true
	
	DebugEvents.debug_message.connect(send_message)

func send_message(message:String) -> void:
	var new_message:Label = message_label_scene.instantiate() as Label
	message_label_container.add_child(new_message)
	new_message.text = message
	await get_tree().create_timer(message_screen_time).timeout
	new_message.queue_free()
