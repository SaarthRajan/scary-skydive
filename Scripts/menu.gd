extends Control

# --------------------
# Menu Buttons Signals
# --------------------

func _on_play_button_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/cutscene.tscn")


func _on_controls_button_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/controls.tscn")


func _on_about_button_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/about.tscn")

func _ready() -> void:
	pass
