extends Area2D

@onready var label = $"../Label"

@export var target_scene: String = "res://cutscene/corredor/cutscene_corredor.tscn"


func _ready():
	input_event.connect(_on_input_event)

	if label:
		label.visible = false


func _on_input_event(_viewport, event, _shape_idx):

	if not (event is InputEventMouseButton):
		return

	if not event.pressed:
		return

	if event.button_index != MOUSE_BUTTON_LEFT:
		return


	# =========================
	# VOLTAR PARA O CORREDOR
	# =========================
	if Dados.voltarquarto:
		get_tree().change_scene_to_file("res://cenas/corredor.tscn")
		return


	# =========================
	# PORTA TRANCADA / CUTSCENE
	# =========================
	if Dados.chave_quarto:
		Audiomanager.open = true

		if target_scene != "":
			get_tree().change_scene_to_file(target_scene)

	else:
		if label:
			label.text = "está trancada"
			label.visible = true

			await get_tree().create_timer(2.0).timeout

			if label:
				label.visible = false
