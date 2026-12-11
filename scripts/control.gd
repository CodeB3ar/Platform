extends Control

# Back to the menu, as in the Godot docs for SceneTree.change_scene_to_file.


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
