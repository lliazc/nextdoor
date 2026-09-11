extends Node2D

@onready var entrada = $EntradaTexto
@onready var botao = $BotaoConfirmar
@onready var mensagem = $Mensagem

var chances := 3


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

	botao.pressed.connect(verificar_codigo)
	entrada.text_submitted.connect(verificar_codigo)

	if mensagem:
		mensagem.text = ""


func _input(event):
	# ESC para sair
	if event is InputEventKey:
		if (
			event.keycode == KEY_ESCAPE
			and event.pressed
			and not event.echo
		):
			get_viewport().set_input_as_handled()

			print("Saindo da senha pelo ESC")

			get_tree().change_scene_to_file(
				"res://inventario/scene/quarto_2.tscn"
			)


func verificar_codigo(texto_digitado = ""):

	if texto_digitado == "":
		texto_digitado = entrada.text.strip_edges()


	# =====================================================
	# SENHA CORRETA
	# =====================================================

	if Dados.verificar_senha_avancada(texto_digitado):

		print("Senha correta!")

		queue_free()

		get_tree().change_scene_to_file(
			"res://cenas/cena_final (1).tscn"
		)

		return


	# =====================================================
	# SENHA ERRADA
	# =====================================================

	chances -= 1

	print("Senha incorreta: ", texto_digitado)
	print("Chances restantes: ", chances)


	# Ainda existem chances
	if chances > 0:

		if chances == 1:
			mensagem.text = "Errado, resta 1 chance"
		else:
			mensagem.text = "Errado, restam %d chances" % chances

		entrada.clear()
		entrada.grab_focus()

		return


	# =====================================================
	# 3 ERROS
	# =====================================================

	mensagem.text = "Você errou todas as chances."

	await get_tree().create_timer(1.5).timeout

	Dados.repeticao += 1
	Dados.resetar_itens()

	print("Repetição aumentada para: ", Dados.repeticao)

	queue_free()

	get_tree().change_scene_to_file(
		"res://inventario/scene/quarto_2.tscn"
	)
