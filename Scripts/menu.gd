extends Control

# MENU PAGE

# CONSTANT
const MOUSE_CLICK_START_TIME = 0.07

func _on_play_button_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/cutscene.tscn")

func _on_controls_button_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/controls.tscn")

func _on_about_button_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/about.tscn")

func _ready() -> void:
	pass
