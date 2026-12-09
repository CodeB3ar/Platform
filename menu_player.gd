extends Node2D

# The character runs along the tilted top of the bottom-left island.
# These values are in screen pixels for the 1280x720 menu.

const LEFT_X := 112.0
const RIGHT_X := 304.0
const LEFT_Y := 573.8
const RIGHT_Y := 562.0
const FEET_OFFSET := 24.0
const SPEED := 62.0
const JUMP_TIME := 0.5
const JUMP_HEIGHT := 30.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var x := 208.0
var dir := 1.0
var jump_t := -1.0
var wait_t := 0.0
var action_t := 1.2
var rng := RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()
	x = (LEFT_X + RIGHT_X) * 0.5
	_update_position()

func _process(delta: float) -> void:
	if wait_t > 0.0:
		wait_t -= delta
		sprite.stop()
		_update_position()
		return

	var jump_offset := 0.0
	if jump_t >= 0.0:
		jump_t += delta
		var t := jump_t / JUMP_TIME
		if t >= 1.0:
			jump_t = -1.0
		else:
			jump_offset = -JUMP_HEIGHT * 4.0 * t * (1.0 - t)

	x += dir * SPEED * delta
	if x <= LEFT_X:
		x = LEFT_X
		dir = 1.0
	elif x >= RIGHT_X:
		x = RIGHT_X
		dir = -1.0

	sprite.flip_h = dir < 0.0
	if not sprite.is_playing():
		sprite.play("walk")

	action_t -= delta
	if action_t <= 0.0 and jump_t < 0.0:
		action_t = rng.randf_range(0.7, 2.0)
		var roll := rng.randf()
		if roll < 0.35:
			jump_t = 0.0
		elif roll < 0.55:
			wait_t = rng.randf_range(0.25, 0.8)
		elif roll < 0.75:
			dir = -dir

	_update_position(jump_offset)

func _update_position(jump_offset: float = 0.0) -> void:
	var t := (x - LEFT_X) / (RIGHT_X - LEFT_X)
	var surface_y := lerpf(LEFT_Y, RIGHT_Y, t)
	position = Vector2(x, surface_y - FEET_OFFSET + jump_offset)
