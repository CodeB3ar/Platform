extends CanvasLayer

# The button shows the three cards one by one, then each card flips.
# Tween calls (tween_interval, tween_callback, parallel):
# Godot Engine documentation, "Tween".

@onready var _cards: Array[TextureRect] = [$Cards/Card1, $Cards/Card2, $Cards/Card3]


func _on_card_button_pressed() -> void:
	for card in _cards:
		card.reset_card()
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	for card in _cards:
		tween.tween_interval(0.16)
		tween.tween_callback(card.show)
		tween.parallel().tween_property(card, "modulate:a", 1.0, 0.24)
		tween.parallel().tween_property(card, "scale", Vector2.ONE, 0.24)
	tween.tween_interval(0.4)
	for card in _cards:
		tween.tween_callback(card.flip)
		tween.tween_interval(0.18)
