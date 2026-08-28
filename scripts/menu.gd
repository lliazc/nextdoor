extends Node2D

func _ready() -> void:
	Audiomanager.sound_on = false
	# Conecta os sinais de input
	$inicio.input_event.connect(_on_input_event_inicio)
	$creditos.input_event.connect(_on_input_event_creditos)

func _on_input_event_inicio(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_tree().change_scene_to_file("res://cutscene/cena1/scene/cena_1.tscn") # cena inicial

func _on_input_event_creditos(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		
		get_tree().change_scene_to_file("res://inventario/scene/creditos.tscn") # cena créditos
