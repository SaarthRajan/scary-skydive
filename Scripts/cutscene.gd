extends Node2D

# -----------------
# Starting Cutscene
# -----------------

func _ready() -> void:
	$AnimationPlayer.play("plane")
	await $AnimationPlayer.animation_finished
	$SFXPlayer.volume_db = -80.0
	$SFXPlayer.stop()
	$SFXPlayer.stream = null
	await get_tree().process_frame
	get_tree().change_scene_to_file.call_deferred("res://Scenes/world.tscn")
