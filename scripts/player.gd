extends CharacterBody2D

# Movement: the Godot docs "basic movement template" for CharacterBody2D.
# Animation choice: the 2D Platformer Demo from the Godot demo projects (MIT).
# Climbing: "Learn Godot 4 by Making a 2D Platformer — Part 5",
# by Christinec_dev (dev.to). Gravity is off while on a ladder.
# Only the speed values and the action names are changed for this game.

const SPEED = 100.0
const JUMP_VELOCITY = -240.0
const CLIMB_SPEED = 60.0

@onready var sprite := $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	if Global.is_climbing:
		velocity.y = Input.get_axis("climb_up", "climb_down") * CLIMB_SPEED
	else:
		if not is_on_floor():
			velocity += get_gravity() * delta

		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if not is_zero_approx(velocity.x):
		if velocity.x > 0.0:
			sprite.scale.x = 1.0
		else:
			sprite.scale.x = -1.0

	move_and_slide()

	var animation := get_new_animation()
	if animation != sprite.animation:
		sprite.play(animation)


func get_new_animation() -> String:
	var animation_new: String
	if is_on_floor():
		if absf(velocity.x) > 0.1:
			animation_new = "run"
		else:
			animation_new = "idle"
	else:
		if velocity.y > 0.0:
			animation_new = "falling"
		else:
			animation_new = "jumping"
	return animation_new
