extends Area2D

@onready var mala_aberta = $MalaAberta
@onready var collision_shape = $area
@onready var hover_label = $Label


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

	if Dados.codfase1 == true:
		$papel.hide()

	if mala_aberta:
		mala_aberta.visible = true

	# =====================================================
	# BONECA
	# =====================================================

	$boneca.mouse_entered.connect(_on_mouse_entered_boneca)
	$boneca.mouse_exited.connect(_on_mouse_exited_boneca)

	# =====================================================
	# PAPEL
	# =====================================================

	$papel.mouse_entered.connect(_on_mouse_entered_papel)
	$papel.mouse_exited.connect(_on_mouse_exited_papel)
	$papel.input_event.connect(_on_input_event_papel)

	# =====================================================
	# FOTOS
	# =====================================================

	$fotos.mouse_entered.connect(_on_mouse_entered_fotos)
	$fotos.mouse_exited.connect(_on_mouse_exited_fotos)

	# =====================================================
	# INPUT DA PRÓPRIA MALA
	# =====================================================

	input_event.connect(_on_input_event)


# =========================================================
# ESC PARA FECHAR A MALA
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

			print("MALA FECHADA PELO ESC")

			_fechar_mala()


# =========================================================
# PAPEL
# =========================================================

func _on_input_event_papel(_viewport, event, _shape_idx):
	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):

		# Impede o clique de chegar na cena de trás
		_viewport.set_input_as_handled()

		hover_label.text = "O item está no seu inventário"
		hover_label.visible = true

		Dados.codfase1 = true
		$papel.hide()


func _on_mouse_entered_papel():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Um papel com símbolo estranho..."


func _on_mouse_exited_papel():
	if hover_label:
		hover_label.visible = false


# =========================================================
# FOTOS
# =========================================================

func _on_mouse_entered_fotos():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Não reconheço ninguem."


func _on_mouse_exited_fotos():
	if hover_label:
		hover_label.visible = false


# =========================================================
# BONECA
# =========================================================

func _on_mouse_entered_boneca():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Uma boneca."


func _on_mouse_exited_boneca():
	if hover_label:
		hover_label.visible = false


# =========================================================
# CLIQUE DENTRO DA MALA
# =========================================================

func _on_input_event(_viewport, event, _shape_idx):
	if (
		event is InputEventMouseButton
		and event.pressed
		and event.button_index == MOUSE_BUTTON_LEFT
	):
		# Impede o clique de chegar na cena de trás
		_viewport.set_input_as_handled()

		print("Clicou dentro da mala - mantém aberta")


# =========================================================
# FECHAR MALA
# =========================================================

func _fechar_mala():
	get_tree().change_scene_to_file(
		"res://cenas/levels/quarto1.tscn"
	)
