extends Button

# Temporary test button: start the level again with the demo on.
# SceneTree.reload_current_scene, Godot Engine documentation.


func _pressed() -> void:
	Global.auto_play = true
	get_tree().reload_current_scene()
