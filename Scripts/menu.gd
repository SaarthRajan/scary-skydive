extends Control


func _on_play_button_button_up() -> void:
	get_tree().change_scene_to_file("res://Scenes/cutscene.tscn")


func _on_controls_button_button_up() -> void:
	get_tree().change_scene_to_file("res://Scenes/controls.tscn")


func _on_about_button_button_up() -> void:
	get_tree().change_scene_to_file("res://Scenes/about.tscn")
