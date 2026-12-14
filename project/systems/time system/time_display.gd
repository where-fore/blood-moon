extends Label

func _ready() -> void:
	UiEvents.time_display_updated.connect(update_display)
	update_display()

func update_display() -> void:
	text = TimeOfDay.get_time_display()
