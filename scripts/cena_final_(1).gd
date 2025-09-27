extends Node2D

@onready var anim: AnimationPlayer = $AnimationPlayer
var pode_pular = false
var tempo_atual = 0.0
var tempo_maximo = 16.0
var incremento = 2.0

func _ready() -> void:
	print("=== INICIANDO _ready() ===")
	
	# Verifica se o AnimationPlayer foi carregado
	if anim == null:
		print("ERRO: AnimationPlayer não encontrado!")
		return
	else:
		print("AnimationPlayer carregado: ", anim.name)
	
	# Verifica se a animação existe
	if not anim.has_animation("fim"):
		return
	
	# Conecta o signal
	var connect_result = anim.animation_finished.connect(_on_animation_finished)
	if connect_result != OK:
		print("ERRO ao conectar signal: ", connect_result)
		return
	else:
		print("Signal conectado com sucesso!")
	
	print("Reproduzindo animação...")
	anim.play("fim")
	print("Animação está tocando? ", anim.is_playing())
	
	# Habilita poder pular após um pequeno delay
	await get_tree().create_timer(1.0).timeout
	pode_pular = true

func _input(event):
	# Verifica se é clique do mouse e se pode pular
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and pode_pular:
		pular_2_segundos()

func pular_2_segundos():
	# Atualiza o tempo atual
	tempo_atual = anim.current_animation_position
	var novoTempo = tempo_atual + incremento
	
	# Limita ao tempo máximo de 20 segundos
	if novoTempo > tempo_maximo:
		novoTempo = tempo_maximo
		pode_pular = false  # Desativa pulos após chegar no máximo
		print("Chegou no tempo máximo de 20 segundos")
	
	# Pula para o novo tempo
	anim.seek(novoTempo, true)
	
	print("Pulou de ", tempo_atual, " para ", novoTempo, " segundos")
	
	# Se chegou no máximo, continua normal daqui pra frente
	if novoTempo >= tempo_maximo:
		print("Continuando animação normalmente...")

func _on_animation_finished(anim_name: String):
	print("=== SIGNAL RECEBIDO ===")
	print("Animação terminou: ", anim_name)
	if anim_name == "fim":
		print("Trocando de cena...")
		get_tree().change_scene_to_file("res://inventario/scene/menu.tscn")

func _process(delta):
	# Debug em tempo real
	if anim.is_playing():
		print("Progresso: ", anim.current_animation_position)
