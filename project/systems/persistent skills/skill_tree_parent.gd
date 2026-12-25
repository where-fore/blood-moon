extends Control
class_name SkillTreeParent

@export var skill_tree_base_scene:PackedScene
var menu:SkillTreeMenu

func _ready() -> void:
	visible = false
	
	var new_child:SkillTreeMenu = skill_tree_base_scene.instantiate() as SkillTreeMenu
	add_child(new_child)
	new_child.continue_button_pressed.connect(hide_skill_tree)
	
	menu = new_child

func show_skill_tree() -> void:
	visible = true
	await menu.fade_in()

func hide_skill_tree() -> void:
	GameflowEvents.player_done_with_prestige_tree.emit() 
	visible = false
