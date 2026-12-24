extends Control

@export var text_display:Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_screen()
	BasicEvents.won_game.connect(won_game)

func won_game() -> void:
	var text_blurb:String = "Victory!\n\nYou have triumphed for the good of all."
	text_blurb += str("\n\n\nFoes were vanquished on: " + TimeOfDay.get_time_display())
	
	basic_screen(text_blurb)

func basic_screen(text_to_set:String) -> void:
	populate_text(text_to_set)
	show_screen()

func show_screen() -> void:
	var tween:Tween = create_tween()
	tween.set_trans(Tween.TRANS_CIRC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate", Color(1,1,1,1), 1.5)
	
	visible = true

func hide_screen() -> void:
	visible = false
	modulate = Color(0,0,0,0)

func populate_text(text:String) -> void:
	text_display.text = text
