extends Node2D

var mouse_offset = Vector2.ZERO
var dragging = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed and get_global_rect().has_point(get_global_mouse_position()):
				dragging = true
				mouse_offset = global_position - get_global_mouse_position()
			elif not event.pressed:
				dragging = false
	elif event is InputEventMouseMotion and dragging:
		global_position = get_global_mouse_position() + mouse_offset

func get_global_rect() -> Rect2:
	# Assume que seu item tem um Sprite2D filho chamado "Sprite"
	var sprite = $"CódigoFase1"
	var size = sprite.texture.get_size() * sprite.scale
	return Rect2(global_position - size/2, size)
