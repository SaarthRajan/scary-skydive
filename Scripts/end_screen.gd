extends Control

# CONSTANT
const MOUSE_CLICK_START_TIME = 0.07

func _on_home_button_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	
	# reset the score and other variables
	Global.reset()
	
	# Switch to Main Menu
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")


func _on_retry_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	
	# reset the score and other variables
	Global.reset()
	
	# Try the game again
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _ready() -> void:
	# Display Final Score
	$ScoreValue.text = str(Global.score).pad_zeros(6)
	$HighScoreValue.text = str(Global.high_score).pad_zeros(6)
