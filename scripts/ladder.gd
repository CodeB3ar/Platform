extends Area2D

# Ladder: "Learn Godot 4 by Making a 2D Platformer — Part 5: Level Creation #2",
# by Christinec_dev (dev.to). The body_entered and body_exited signals
# set the climbing flag on the player.
# Reset velocity on exit: note from the "Barrel Blast" ladder workshop,
# jvdesignstudio.co.uk.


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.is_climbing = true


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		Global.is_climbing = false
		if body is CharacterBody2D:
			body.velocity.y = 0.0
