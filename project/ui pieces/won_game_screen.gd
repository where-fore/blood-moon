extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_screen()
	BasicEvents.won_game.connect(show_screen)

func show_screen() -> void:
	var tween:Tween = create_tween()
	tween.set_trans(Tween.TRANS_CIRC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate", Color(1,1,1,1), 1.5)
	
	visible = true

func hide_screen() -> void:
	visible = false
	modulate = Color(0,0,0,0)
	
