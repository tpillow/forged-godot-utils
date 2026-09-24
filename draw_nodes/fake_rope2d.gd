@tool
class_name FakeRope2D
extends Line2D

@export var start_pos := Vector2(0, 0):
	get: return start_pos
	set(value):
		start_pos = value
		_refresh()

@export var end_pos := Vector2(0, 0):
	get: return end_pos
	set(value):
		end_pos = value
		_refresh()

@export var droop_multiplier := Vector2(0, 0.25):
	get: return droop_multiplier
	set(value):
		droop_multiplier = value
		_refresh()

@export var num_segments: int = 20:
	get: return num_segments
	set(value):
		num_segments = value
		_refresh()

func _ready() -> void:
	_refresh()

func _refresh() -> void:
	if not is_node_ready(): return
	
	clear_points()
	var mid := (start_pos + end_pos) / 2.0
	var control_pos := mid + (start_pos - end_pos) * droop_multiplier
	
	for i in range(num_segments + 1):
		var t := float(i) / num_segments
		var q0 := start_pos.lerp(control_pos, t)
		var q1 := control_pos.lerp(end_pos, t)
		var pos := q0.lerp(q1, t)
		add_point(pos)
