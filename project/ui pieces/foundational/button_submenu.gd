extends TextureButton

@export var submenu:Control
@export var unlock_menu:UnlockMenu

var saved_tooltip_text:String

func _ready() -> void:
	saved_tooltip_text = tooltip_text
	
	if not submenu: push_error("did not assign export variable: 'submenu'")
	submenu.visible = false
	
	if unlock_menu:
		unlock_menu.activate_parent.connect(show_button)
		unlock_menu.deactivate_parent.connect(hide_button)
		unlock_menu.deactivate_menu()

func _on_pressed() -> void:
	match submenu.visible:
		false: show_submenu()
		true: hide_submenu()

func show_submenu() -> void:
	submenu.visible = true
	saved_tooltip_text = tooltip_text
	tooltip_text = ""

func hide_submenu() -> void:
	submenu.visible = false
	tooltip_text = saved_tooltip_text

func show_button() -> void:
	hide_submenu()
	visible = true

func hide_button() -> void:
	visible = false
	hide_submenu()
