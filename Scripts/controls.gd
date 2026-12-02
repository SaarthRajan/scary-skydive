extends Control


func _on_exit_button_button_up() -> void:
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
