extends Control
class_name UICombatant

var combatant_to_track:Combatant
@export var health_label:Label
@export var attack_label:Label
@export var speed_label:Label
@export var turn_timer:TurnTimer
@export var portrait:TextureRect
@export var death_colour:ColorRect

func _ready() -> void:
	death_colour.visible = false
	UiEvents.combatant_ui_update.connect(update)

func setup(combatant:Combatant) -> void:	
	combatant_to_track = combatant
	if not combatant_to_track: push_error(name, " was not assigned a combatant to track")
	
	if not turn_timer: push_error(name, " was not assigned a turntimer to track")
	turn_timer.setup(combatant_to_track)
	
	combatant.send_ui_update()
	
	combatant.died.connect(death_animation)

func update(combatant:Combatant) -> void:
	if combatant == combatant_to_track:
		health_label.text = str(combatant.current_max_health - combatant.current_sustained_damage)
		attack_label.text = str(combatant.current_attack)
		speed_label.text = str(snappedf(combatant.current_hasted_attack_speed, 0.01))
		portrait.texture = combatant.combatant_data.portrait
		turn_timer.update()

func death_animation(_combatant_who_died:Combatant) -> void:
	var animation_time:float = 1.0 / GlobalSettings.combat_time_scale
	var pause_time:float = 0.8 / GlobalSettings.combat_time_scale
	
	death_colour.modulate = Color(1,1,1,0)
	death_colour.visible = true
	
	var tween:Tween = create_tween()
	tween.tween_property(death_colour, "modulate", Color(1,1,1,1), animation_time)
	
	await tween.finished
	await get_tree().create_timer(pause_time).timeout
	UiEvents.death_animation_filled.emit()
	
	await hide_death_animation()
	UiEvents.death_animation_finished.emit()

func hide_death_animation() -> void:
	var animation_time:float = 0.3 / GlobalSettings.combat_time_scale
	var tween:Tween = create_tween()
	tween.set_ease(Tween.EASE_IN)
	tween.set_trans(Tween.TRANS_CIRC)
	tween.tween_property(death_colour, "modulate", Color(1,1,1,0), animation_time)
	
	await tween.finished
	death_colour.visible = false
