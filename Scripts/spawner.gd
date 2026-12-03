extends Node2D

const SPAWN_RANGE_L: float = 48.0
const SPAWN_RANGE_R: float = 592.0
const SPAWN_RANGE_VERT: float = 392.0

@export var obstacles: Array[PackedScene]

func _on_timer_timeout() -> void:
	var obj = obstacles.pick_random().instantiate()
	add_child(obj)
	obj.position = Vector2(
		randf_range(
			48, 592
		),
		392
	)
