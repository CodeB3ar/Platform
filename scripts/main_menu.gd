extends Control

# Scene changes, as in the Godot docs for SceneTree.change_scene_to_file.
# The island bob and the menu character now run on AnimationPlayer nodes.


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/node_2d.tscn")


func _on_creds_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Credits.tscn")


func _on_exit_pressed() -> void:
	get_tree().quit()
