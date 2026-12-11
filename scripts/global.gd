extends Node

# Shared state for the climbing flag.
# Autoload singleton: "Learn Godot 4 by Making a 2D Platformer — Part 5",
# by Christinec_dev (dev.to), and the Godot docs page on singletons.

var is_climbing := false

# Set by the PLAY button: the level starts the demo on load.
var auto_play := false

# Run number for the dead person at the start of the level.
# Kept in the autoload: "Singletons (Autoload)", Godot Engine documentation.
var run_number := 0

