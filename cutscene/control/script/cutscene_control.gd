extends Node2D

@onready var anim: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	print("=== INICIANDO _ready() ===")
	Dados.gravador = true
	
	# Verifica se o AnimationPlayer foi carregado
	if anim == null:
		print("ERRO: AnimationPlayer não encontrado!")
		return
	else:
		print("AnimationPlayer carregado: ", anim.name)
	
	# Verifica se a animação existe
	if not anim.has_animation("audios"):
		print("ERRO: Animação 'audios' não existe!")
		print("Animações disponíveis: ", anim.get_animation_list())
		return
	else:
		print("Animação 'audios' encontrada!")
	
	# Conecta o signal
	var connect_result = anim.animation_finished.connect(_on_animation_finished)
	if connect_result != OK:
		print("ERRO ao conectar signal: ", connect_result)
		return
	else:
		print("Signal conectado com sucesso!")
	
	print("Reproduzindo animação...")
	anim.play("audios")
	print("Animação está tocando? ", anim.is_playing())

func _on_animation_finished(anim_name: String):
	print("=== SIGNAL RECEBIDO ===")
	print("Animação terminou: ", anim_name)
	if anim_name == "audios":
		print("Trocando de cena...")
		get_tree().change_scene_to_file("res://cenas/levels/sala_control.tscn")

func _process(delta):
	# Debug em tempo real
	if anim.is_playing():
		print("Progresso: ", anim.current_animation_position)
