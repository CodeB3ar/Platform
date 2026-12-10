extends Control

# The bottom-left island stays still, because the character stands on it.
# The other three bob up and down, each with its own speed and phase.

const BOB_AMPLITUDE := 5.0
const BOB_SPEEDS := [0.9, 0.7, 1.1]
const BOB_PHASES := [0.0, 2.1, 4.2]

var _time := 0.0
var _islands: Array[Sprite2D] = []
var _base_y: Array[float] = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_islands.append($IslandTopLeft)
	_islands.append($IslandTopRight)
	_islands.append($IslandBottomRight)
	for island in _islands:
		_base_y.append(island.position.y)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_time += delta
	for i in _islands.size():
		var bob: float = sin(_time * BOB_SPEEDS[i] + BOB_PHASES[i]) * BOB_AMPLITUDE
		_islands[i].position.y = round(_base_y[i] + bob)


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/node_2d.tscn") # Replace with function body.


func _on_creds_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Credits.tscn") # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit() # Replace with function body.
