extends Node2D

# -----------------
# Starting Cutscene
# -----------------

func _ready() -> void:
	$AnimationPlayer.play("plane")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://Scenes/world.tscn")
