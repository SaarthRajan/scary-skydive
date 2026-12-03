extends Control


func _on_home_button_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	
	Global.reset()
	
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")


func _on_retry_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	
	Global.reset()
	
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _ready() -> void:
	$ScoreValue.text = str(Global.score).pad_zeros(6)
	$HighScoreValue.text = str(Global.high_score).pad_zeros(6)
