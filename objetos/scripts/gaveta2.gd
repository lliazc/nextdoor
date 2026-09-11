extends Area2D

@onready var gaveta = $GavetaComChaveFase1
@onready var collision_shape = $CollisionShape2D
@onready var hover_label = $Label


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

	# =====================================================
	# PAPEL
	# =====================================================

	if Dados.codfase1:
		$papel.hide()
	else:
		$papel.show()


	# =====================================================
	# CHAVE
	# =====================================================

	if Dados.chave_quarto:
		$chave.hide()
	else:
		$chave.show()


	# =====================================================
	# GAVETA
	# =====================================================

	if gaveta:
		gaveta.visible = true


	# =====================================================
	# LABEL
	# =====================================================

	if hover_label:
		hover_label.visible = false


	# =====================================================
	# SIGNALS DO PAPEL
	# =====================================================

	$papel.mouse_entered.connect(_on_mouse_entered_papel)
	$papel.mouse_exited.connect(_on_mouse_exited_papel)
	$papel.input_event.connect(_on_input_event_papel)


	# =====================================================
	# SIGNALS DOS REMÉDIOS
	# =====================================================

	$remedios.mouse_entered.connect(_on_mouse_entered_remedios)
	$remedios.mouse_exited.connect(_on_mouse_exited_remedios)


	# =====================================================
	# SIGNALS DA CHAVE
	# =====================================================

	$chave.mouse_entered.connect(_on_mouse_entered_chave)
	$chave.mouse_exited.connect(_on_mouse_exited_chave)
	$chave.input_event.connect(_on_input_event_chave)


# =========================================================
# INPUT DO PAPEL
# =========================================================

func _on_input_event_papel(_viewport, event, _shape_idx):

	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede que o clique chegue na cena de trás
		_viewport.set_input_as_handled()

		Dados.codfase1 = true

		$papel.hide()


# =========================================================
# INPUT DA CHAVE
# =========================================================

func _on_input_event_chave(_viewport, event, _shape_idx):

	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede que o clique chegue na cena de trás
		_viewport.set_input_as_handled()

		Dados.chave_quarto = true

		$chave.hide()

		Dados.chave_reset = true

		if hover_label:

			hover_label.text = "Chave coletada!"

			await get_tree().create_timer(1.5).timeout

			hover_label.visible = false


# =========================================================
# HOVER DA CHAVE
# =========================================================

func _on_mouse_entered_chave():

	if hover_label and not Dados.chave_quarto:

		hover_label.visible = true

		hover_label.text = "Uma chave."


func _on_mouse_exited_chave():

	if hover_label:

		hover_label.visible = false


# =========================================================
# REMÉDIOS
# =========================================================

func _on_mouse_entered_remedios():

	if hover_label:

		hover_label.visible = true

		hover_label.text = "Remédios.."


func _on_mouse_exited_remedios():

	if hover_label:

		hover_label.visible = false


# =========================================================
# PAPEL HOVER
# =========================================================

func _on_mouse_entered_papel():

	if hover_label:

		hover_label.visible = true

		hover_label.text = "Nada importante."


func _on_mouse_exited_papel():

	if hover_label:

		hover_label.visible = false


# =========================================================
# ESC PARA FECHAR A GAVETA
# =========================================================

func _input(event):

	if event is InputEventKey:

		if (
			event.keycode == KEY_ESCAPE
			and event.pressed
			and not event.echo
		):

			# Impede que o ESC chegue na cena que está atrás
			get_viewport().set_input_as_handled()

			print("GAVETA FECHADA PELO ESC")

			_fechar_gaveta()


# =========================================================
# FECHAR GAVETA
# =========================================================

func _fechar_gaveta():

	if Dados.repeticao >= 2:

		get_tree().change_scene_to_file(
			"res://inventario/scene/quarto_2.tscn"
		)

	elif Dados.repeticao == 1:

		get_tree().change_scene_to_file(
			"res://cenas/levels/quarto1.tscn"
		)
