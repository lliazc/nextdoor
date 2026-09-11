extends Node2D

@onready var hover_label = $Label


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	# Conectar sinais da chave
	$areagaveta/chave_control.mouse_entered.connect(_on_mouse_entered)
	$areagaveta/chave_control.mouse_exited.connect(_on_mouse_exited)
	$areagaveta/chave_control.input_event.connect(_on_input_event_chave)

	# Verificar se a chave já foi pega
	if Dados.chave_control:
		$areagaveta/chave_control.hide()

	# Label começa escondida
	if hover_label:
		hover_label.visible = false


# =========================================================
# ESC PARA FECHAR
# =========================================================

func _input(event):
	if event is InputEventKey:
		if (
			event.keycode == KEY_ESCAPE
			and event.pressed
			and not event.echo
		):
			# Impede o ESC de chegar na cena de trás
			get_viewport().set_input_as_handled()

			print("GAVETA FECHADA PELO ESC")

			get_tree().change_scene_to_file(
				"res://cenas/levels/escritorio.tscn"
			)


# =========================================================
# HOVER DA CHAVE
# =========================================================

func _on_mouse_entered():
	hover_label.visible = true
	hover_label.text = "Outra chave."


func _on_mouse_exited():
	hover_label.visible = false


# =========================================================
# PEGAR A CHAVE
# =========================================================

func _on_input_event_chave(_viewport, event, _shape_idx):

	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede o clique de chegar na cena de trás
		_viewport.set_input_as_handled()

		# Pegar a chave
		Dados.chave_control = true

		print("Chave de controle pega!")

		# Esconder a chave
		$areagaveta/chave_control.hide()

		# Mostrar feedback
		hover_label.visible = true
		hover_label.text = "Chave coletada!"

		await get_tree().create_timer(1.5).timeout

		# Fechar e voltar para o escritório
		get_tree().change_scene_to_file(
			"res://cenas/levels/escritorio.tscn"
		)
