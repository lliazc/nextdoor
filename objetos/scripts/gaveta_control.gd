extends Node2D

@onready var hover_label = $Label


func _ready() -> void:

	process_mode = Node.PROCESS_MODE_ALWAYS


	# =====================================================
	# ESTADO DOS ITENS
	# =====================================================

	if Dados.gravador:
		$areagaveta/gravador.hide()

	if Dados.tradutor:
		$areagaveta/tradutor.hide()


	# =====================================================
	# GRAVADOR
	# =====================================================

	$areagaveta/gravador.mouse_exited.connect(
		_on_mouse_exited_gravador
	)

	$areagaveta/gravador.input_event.connect(
		_on_input_event_gravador
	)

	$areagaveta/gravador.mouse_entered.connect(
		_on_mouse_entered_gravador
	)


	# =====================================================
	# TRADUTOR
	# =====================================================

	$areagaveta/tradutor.mouse_exited.connect(
		_on_mouse_exited_tradutor
	)

	$areagaveta/tradutor.input_event.connect(
		_on_input_event_tradutor
	)

	$areagaveta/tradutor.mouse_entered.connect(
		_on_mouse_entered_tradutor
	)


	# =====================================================
	# LABEL
	# =====================================================

	if hover_label:
		hover_label.visible = false


# =========================================================
# ESC PARA FECHAR A CENA
# =========================================================

func _input(event):

	if event is InputEventKey:

		if (
			event.keycode == KEY_ESCAPE
			and event.pressed
			and not event.echo
		):

			# Impede que o ESC chegue na cena de trás
			get_viewport().set_input_as_handled()

			print("GAVETA FECHADA PELO ESC")

			get_tree().change_scene_to_file(
				"res://cenas/levels/sala_control.tscn"
			)


# =========================================================
# GRAVADOR
# =========================================================

func _on_mouse_entered_gravador():

	hover_label.visible = true
	hover_label.text = "Um gravador..."


func _on_mouse_exited_gravador():

	hover_label.visible = false


func _on_input_event_gravador(
	_viewport,
	event,
	_shape_idx
):

	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede o clique de chegar na cena de trás
		_viewport.set_input_as_handled()

		Dados.gravador = true

		$areagaveta/gravador.hide()

		get_tree().change_scene_to_file(
			"res://cutscene/control/scene/cutscene_control.tscn"
		)


# =========================================================
# TRADUTOR
# =========================================================

func _on_mouse_entered_tradutor():

	hover_label.visible = true
	hover_label.text = "Parece um tradutor"


func _on_mouse_exited_tradutor():

	hover_label.visible = false


func _on_input_event_tradutor(
	_viewport,
	event,
	_shape_idx
):

	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede o clique de chegar na cena de trás
		_viewport.set_input_as_handled()

		Dados.tradutor = true

		# Esconde o item
		$areagaveta/tradutor.hide()

		hover_label.visible = true
		hover_label.text = "Esse papel traduz todos os códigos que eu vi."

		await get_tree().create_timer(3).timeout

		hover_label.visible = false

		print("Tradutor coletado!")
