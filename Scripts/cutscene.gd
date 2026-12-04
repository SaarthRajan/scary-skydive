extends Node2D

# STARTING CUTSCENE

func _ready() -> void:
	$AnimationPlayer.play("plane")
	await $AnimationPlayer.animation_finished
	
	# the below code was added to debug an 
	# audio player error on browsers
	$SFXPlayer.volume_db = -80.0
	$SFXPlayer.stop()
	$SFXPlayer.stream = null
	await get_tree().process_frame
	
	# start the game
	get_tree().change_scene_to_file.call_deferred("res://Scenes/world.tscn")
