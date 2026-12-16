extends Control

@export var skill_tree_base_scene:PackedScene

func _ready() -> void:
	visible = false
	var new_child:Node = skill_tree_base_scene.instantiate()
	add_child(new_child)
