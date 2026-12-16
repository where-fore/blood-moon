extends Node

var _current_time:int = 1
var _time_max_per_day:int = 6
var _current_day:int = 1
var _time_display_array:Array[String] = [
	&"Pre-Dawn", &"Morning", &"Midday", &"Afternoon", &"Sunset", &"Dark Hours"
	]
var day_when_world_ends:int = 6

func _ready() -> void:
	BasicEvents.time_step_passed.connect(_time_moves_forward)

func _time_moves_forward() -> void:
	_current_time += 1
	if _current_time >= _time_max_per_day:
		_current_day += 1
		_current_time = 1
	
	UiEvents.time_display_updated.emit()
	
	check_if_times_up()

func check_if_times_up() -> void:
	if _current_day >= day_when_world_ends:
		return #send event that gameflow manager or similar hears

func get_time_display() -> String:
	var to_return:String = str("Day ", str(_current_day), ": ") + _time_display_array[_current_time]
	return to_return
