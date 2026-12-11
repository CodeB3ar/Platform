extends TextureRect

# Hover animations: "Drag, Drop, and Tween Animations" (Module 4, Lesson 2),
# learn-godot, bjamba.github.io. Hover lift, wobble and tween killing.
# Tween calls: Godot Engine documentation, "Tween".
# Flip by scaling x to a near-zero value: "Card flipping in Godot",
# by Justin Calleja, justincalleja.com.

@export var blank_texture: Texture2D

const HOVER_LIFT := Vector2(0, -24)
const HOVER_SCALE := Vector2(1.08, 1.08)
const HOVER_TILT := 0.05

var _back_texture: Texture2D
var _base_position: Vector2
var _hover_tween: Tween


func _ready() -> void:
	_back_texture = texture
	_base_position = position
	mouse_entered.connect(_on_hover_in)
	mouse_exited.connect(_on_hover_out)


# Put the card back to its start state, hidden and face down.
func reset_card() -> void:
	if _hover_tween:
		_hover_tween.kill()
	hide()
	texture = _back_texture
	position = _base_position
	scale = Vector2(0.2, 0.2)
	rotation = 0.0
	modulate = Color(1, 1, 1, 0)
	z_index = 0


# Turn the card over: flatten it, swap the face, then bring it back.
func flip() -> void:
	if _hover_tween:
		_hover_tween.kill()
	position = _base_position
	scale = Vector2.ONE
	rotation = 0.0
	modulate = Color.WHITE
	z_index = 0
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale:x", 0.02, 0.22)
	tween.tween_callback(_swap_texture)
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale:x", 1.0, 0.26)


func _swap_texture() -> void:
	texture = blank_texture


func _on_hover_in() -> void:
	if _hover_tween:
		_hover_tween.kill()
	z_index = 1
	_hover_tween = create_tween()
	_hover_tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_hover_tween.tween_property(self, "position", _base_position + HOVER_LIFT, 0.12)
	_hover_tween.parallel().tween_property(self, "scale", HOVER_SCALE, 0.12)
	_hover_tween.parallel().tween_property(self, "rotation", -HOVER_TILT, 0.12)
	_hover_tween.tween_property(self, "scale", Vector2(1.04, 1.12), 0.09)
	_hover_tween.tween_property(self, "scale", Vector2(1.1, 1.04), 0.09)
	_hover_tween.tween_property(self, "rotation", HOVER_TILT, 0.09)
	_hover_tween.tween_property(self, "scale", HOVER_SCALE, 0.09)
	_hover_tween.parallel().tween_property(self, "rotation", 0.0, 0.09)


func _on_hover_out() -> void:
	if _hover_tween:
		_hover_tween.kill()
	z_index = 0
	_hover_tween = create_tween()
	_hover_tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_hover_tween.tween_property(self, "position", _base_position, 0.12)
	_hover_tween.parallel().tween_property(self, "scale", Vector2.ONE, 0.12)
	_hover_tween.parallel().tween_property(self, "rotation", 0.0, 0.12)
