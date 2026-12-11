extends Node2D

# The label shows the run number: a word, then a number.
# Label text with a value: "Score and replay" (Your first 3D game, part 8),
# Godot Engine documentation. The example is text = "Score: %s" % score.
# The number stays after a scene change: "Singletons (Autoload)",
# Godot Engine documentation. The project already has the Global autoload.

@onready var label: Label = $Label


func _ready() -> void:
	Global.run_number += 1
	label.text = "RUN %s" % Global.run_number
