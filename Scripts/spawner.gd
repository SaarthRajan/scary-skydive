extends Node2D


# CONSTANTS

# defines the range where the objects can spawn
const SPAWN_RANGE_L: float = 48.0
const SPAWN_RANGE_R: float = 592.0
const SPAWN_RANGE_VERT: float = 392.0

# exported so i can change it with the UI hehe
@export var obstacles: Array[PackedScene]


func _on_timer_timeout() -> void:
	var obj = obstacles.pick_random().instantiate()
	add_child(obj)
	obj.position = Vector2(
		randf_range(
			SPAWN_RANGE_L, SPAWN_RANGE_R
		),
		SPAWN_RANGE_VERT
	)
