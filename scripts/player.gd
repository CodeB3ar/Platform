extends CharacterBody2D

# Player movement, adapted from the tutorial.
# This is a side view: left and right on the ground, Space to jump.

const MAX_SPEED := 100.0
const GRAVITY := 800.0
const JUMP_VELOCITY := -240.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_direction := Vector2.RIGHT


func _physics_process(delta: float) -> void:
	# Gravity pulls the player down while it is in the air.
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Space jumps, but only from the ground.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# The tutorial reads four actions here. This game needs only two.
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * MAX_SPEED

	move_and_slide()

	if direction != 0.0:
		last_direction.x = direction
		sprite.flip_h = direction < 0.0

	_play_animation(direction)


func _play_animation(direction: float) -> void:
	var wanted := "idle"

	if not is_on_floor():
		wanted = "jump" if velocity.y < 0.0 else "fall"
	elif direction != 0.0:
		wanted = "walk"

	if sprite.animation != wanted:
		sprite.play(wanted)
