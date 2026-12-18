extends TextureButton

var disabled_color:Color = Color(0.5, 0.5, 0.5, 1)
var enabled_color:Color = Color(1, 1, 1, 1)

func _ready() -> void:
	modulate = disabled_color


func _on_pressed() -> void:
	modulate = enabled_color
