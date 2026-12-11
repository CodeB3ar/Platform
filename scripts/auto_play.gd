extends Node2D

# Temporary demo for the PLAY button: the character walks, jumps and
# finishes the level by itself. It uses the same controls as the player.
# Input.action_press and Input.action_release: Godot Engine documentation,
# "Input". The walk-to-point and jump-at-the-edge logic is glue code for
# this test button.

const REACH := 6.0
const STEP_UP := 4.0
const JUMP_HOLD := 0.08

# A point is x and y of the player centre when standing on the floor.
# z = 1: jump when the player gets to this point (a ledge edge).
const WAYPOINTS := [
	Vector3(100, 374, 1),
	Vector3(150, 358, 0),
	Vector3(166, 358, 1),
	Vector3(208, 390, 0),
	Vector3(232, 390, 1),
	Vector3(288, 406, 0),
	Vector3(312, 406, 1),
	Vector3(352, 390, 0),
	Vector3(376, 390, 1),
	Vector3(440, 406, 0),
	Vector3(504, 406, 1),
	Vector3(556, 390, 0),
	Vector3(600, 390, 1),
	Vector3(658, 438, 0),
	Vector3(680, 438, 1),
	Vector3(726, 486, 0),
	Vector3(760, 486, 1),
	Vector3(779, 470, 1),
	Vector3(840, 454, 0),
	Vector3(888, 454, 1),
	Vector3(926, 454, 0),
	Vector3(966, 454, 0),
]

@onready var player: CharacterBody2D = get_parent().get_node("Player")

var _index := 0
var _active := false
var _jump_time := 0.0


func _ready() -> void:
	set_physics_process(false)
	if Global.auto_play:
		Global.auto_play = false
		start()


func start() -> void:
	Input.action_release("move_left")
	Input.action_release("move_right")
	Input.action_release("jump")
	_index = 0
	_active = true
	set_physics_process(true)


func _physics_process(delta: float) -> void:
	if not _active:
		return
	if _jump_time > 0.0:
		_jump_time -= delta
		if _jump_time <= 0.0:
			Input.action_release("jump")
	if player == null:
		return
	if _index >= WAYPOINTS.size():
		_finish()
		return
	var waypoint: Vector3 = WAYPOINTS[_index]
	var dx: float = waypoint.x - player.position.x
	var dy: float = waypoint.y - player.position.y
	if player.is_on_floor() and absf(dx) <= REACH and absf(dy) <= 16.0:
		_index += 1
		if waypoint.z > 0.0:
			_jump()
		return
	_walk(dx)
	if player.is_on_floor() and dy < -STEP_UP and absf(dx) < 48.0:
		_jump()


func _walk(dx: float) -> void:
	if dx > 1.0:
		Input.action_release("move_left")
		Input.action_press("move_right")
	elif dx < -1.0:
		Input.action_release("move_right")
		Input.action_press("move_left")
	else:
		Input.action_release("move_left")
		Input.action_release("move_right")


func _jump() -> void:
	if _jump_time > 0.0:
		return
	Input.action_press("jump")
	_jump_time = JUMP_HOLD


func _finish() -> void:
	_active = false
	set_physics_process(false)
	Input.action_release("move_left")
	Input.action_release("move_right")
	Input.action_release("jump")
	if player:
		player.velocity.x = 0.0
