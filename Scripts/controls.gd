extends Control

# -------------
# Controls Page
# -------------

func _on_exit_button_button_up() -> void:
	$MouseClick.play(0.07)
	await $MouseClick.finished
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func _ready() -> void:
	pass
