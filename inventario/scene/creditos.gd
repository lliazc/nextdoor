extends Node2D

func _ready() -> void:
	$Area2D.input_event.connect(_on_input_event_voltar)
	
func _on_input_event_voltar(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_tree().change_scene_to_file("res://inventario/scene/menu.tscn")
