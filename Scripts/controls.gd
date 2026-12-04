extends Control

# Controls Page

# CONSTANT
const MOUSE_CLICK_START_TIME = 0.07

func _on_exit_button_button_up() -> void:
	$MouseClick.play(MOUSE_CLICK_START_TIME)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func _ready() -> void:
	pass
