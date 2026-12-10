extends Node2D

# Fixed 6 second loop for the character on the main menu.
# The character starts and ends at the same spot, so the loop is clean.

const LEFT_X := 112.0
const RIGHT_X := 304.0
const LEFT_Y := 562.0
const RIGHT_Y := 573.8
const FEET_OFFSET := 24.0
const JUMP_TIME := 0.5
const JUMP_HEIGHT := 30.0
const CYCLE := 6.0
const SURFACE_ANGLE := 3.52

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var t := 0.0
var x := 208.0
var dir := 1.0

func _ready() -> void:
	sprite.speed_scale = 1.25
	sprite.rotation = deg_to_rad(SURFACE_ANGLE)
	sprite.self_modulate = Color(1, 1, 1, 1)
	_update_position()

func _process(delta: float) -> void:
	t = fmod(t + delta, CYCLE)

	if t < 1.5:
		x = 208.0 + (t / 1.5) * 96.0
		dir = 1.0
	elif t < 4.5:
		x = 304.0 - ((t - 1.5) / 3.0) * 192.0
		dir = -1.0
	else:
		x = 112.0 + ((t - 4.5) / 1.5) * 96.0
		dir = 1.0

	var jump_offset := 0.0
	for start in [3.0, 5.25]:
		var jt: float = t - start
		if jt >= 0.0 and jt < JUMP_TIME:
			var p: float = jt / JUMP_TIME
			jump_offset = JUMP_HEIGHT * 4.0 * p * (1.0 - p)

	sprite.flip_h = dir < 0.0
	_update_position(jump_offset)

func _update_position(jump_offset: float = 0.0) -> void:
	var k := (x - LEFT_X) / (RIGHT_X - LEFT_X)
	var surface_y := lerpf(LEFT_Y, RIGHT_Y, k)
	var a := deg_to_rad(SURFACE_ANGLE)
	var normal := Vector2(sin(a), -cos(a))
	position = Vector2(x, surface_y - FEET_OFFSET) + normal * jump_offset
