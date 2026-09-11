extends Node2D

@onready var entrada = $EntradaTexto
@onready var botao = $BotaoConfirmar
@onready var label = $Label
@onready var area2d = $Area2D

func _ready():
	label.text = "Use os papeis achados no escritório para descobrir o código."
	await get_tree().create_timer(3).timeout
	label.visible = false
	botao.pressed.connect(verificar_codigo)
	entrada.text_submitted.connect(verificar_codigo)
	area2d.input_event.connect(_on_input_event_area)
	
	# Debug para verificar se a Area2D está configurada corretamente
	print("Area2D carregada:", area2d != null)
	print("CollisionShape2D carregado:", area2d.get_child_count() > 0)

func verificar_codigo(texto_digitado = ""):
	if texto_digitado == "":
		texto_digitado = entrada.text.strip_edges()
	
	if Dados.verificar_esc_senha_avancada(texto_digitado):
		Dados.esc_var = true
		queue_free()
		print("Senha correta!")
		get_tree().change_scene_to_file("res://cenas/corredor.tscn")
	else:
		print("Senha incorreta: ", texto_digitado)
		label.visible = true
		label.text = "Está incorreto."

func _on_input_event_area(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Clicou na Area2D - Fechando cena")
		queue_free()

# Alternativa: detectar clique em qualquer lugar da tela
func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Verifica se o clique NÃO foi na entrada, botão ou label
		var mouse_pos = get_global_mouse_position()
		var entrada_rect = entrada.get_global_rect()
		var botao_rect = botao.get_global_rect()
		var label_rect = label.get_global_rect()
		
		if not entrada_rect.has_point(mouse_pos) and not botao_rect.has_point(mouse_pos) and not label_rect.has_point(mouse_pos):
			print("Clicou fora dos elementos - Fechando cena")
			queue_free()
