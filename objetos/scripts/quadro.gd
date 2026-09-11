extends Node2D

@onready var label = $Area2D/Label
@onready var falas = $Area2D/Labelfalas
@onready var chave = $Area2D/frente/comchave/chave
@onready var btn_girar = $Area2D/Control/girar
@onready var anim = $anim

@onready var quadro = $Area2D
@onready var colisao_quadro = $Area2D/CollisionShape2D

var quadro_girado := false


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

	# A chave começa escondida
	chave.hide()
	label.hide()

	# Conecta os botões
	btn_girar.pressed.connect(btn_gira)
	chave.pressed.connect(chave_btn)


# =========================================================
# INPUT
# =========================================================

func _input(event):
	# =====================================================
	# ESC PARA FECHAR A CENA
	# =====================================================

	if event is InputEventKey:

		if event.keycode == KEY_ESCAPE and event.pressed:

			# Impede que o ESC chegue na cena de trás
			get_viewport().set_input_as_handled()

			print("QUADRO FECHADO PELO ESC")

			queue_free()

			return


# =========================================================
# GIRAR O QUADRO
# =========================================================

func btn_gira():
	quadro_girado = true

	# Só mostra a chave se o jogador ainda não pegou
	if not Dados.chave_escritorio:
		chave.show()
	else:
		chave.hide()

	anim.play("flip_card")


# =========================================================
# PEGAR A CHAVE
# =========================================================

func chave_btn():
	print("CHAVE PEGADA")

	Dados.chave_escritorio = true

	chave.hide()


# =========================================================
# TEXTO DO MOUSE
# =========================================================

func _on_mouse_entered_():
	label.show()
	label.text = "Clique aqui para girar"


func _on_mouse_exited():
	label.hide()


func _on_mouse_exited_chave():
	label.hide()
