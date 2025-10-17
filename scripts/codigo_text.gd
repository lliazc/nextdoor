extends Node2D

@onready var entrada = $EntradaTexto
@onready var botao = $BotaoConfirmar

func _ready():
	botao.pressed.connect(verificar_codigo)
	entrada.text_submitted.connect(verificar_codigo)

func verificar_codigo(texto_digitado = ""):
	if texto_digitado == "":
		texto_digitado = entrada.text.strip_edges()
	
	if Dados.verificar_senha_avancada(texto_digitado):
		print("Senha correta!")
		get_tree().change_scene_to_file("res://cenas/cena_final (1).tscn")
	else:
		print("Senha incorreta: ", texto_digitado)
		Dados.repeticao += 1  # 👈 INCREMENTA A REPETIÇÃO
		Dados.resetar_itens()
		print("Repetição aumentada para: ", Dados.repeticao)
		get_tree().change_scene_to_file("res://inventario/scene/quarto_2.tscn")
