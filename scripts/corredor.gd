extends Node2D

@onready var scene: String = " "
@onready var hover_label = $Label
@onready var hover_falas = $Labelfalas
@onready var quadro: PackedScene = preload("res://objetos/scene/quadro.tscn")
@onready var luz = $corredorluz2
@export var inimigo_cena: PackedScene = preload("res://cenas/inimigo.tscn")
var inimigo_instancia: Node2D
@onready var inimigos_node = $Inimigos
@onready var btn_voltar = $quarto

var inimigo_timer: Timer  # Timer para controlar o tempo do inimigo
var inimigos_spawnados: int = 0  # Contador de inimigos
const MAX_INIMIGOS = 4  # Quantos inimigos devem aparecer

func _ready():
	Dados.voltarquarto == true
	btn_voltar.pressed.connect(voltar_quarto)
	inimigos_node.visible = true
	inimigos_spawnados = 0

	piscar_luz()
	
	if hover_label:
		hover_label.visible = false
	
	$recepcao.hide()
	$escritorio.mouse_entered.connect(_on_mouse_entered_escritorio)
	$escritorio.mouse_exited.connect(_on_mouse_exited_escritorio)
	$escritorio.input_event.connect(_on_input_event_escritorio)

	$SalaControle.mouse_entered.connect(_on_mouse_entered_SalaControl)
	$SalaControle.mouse_exited.connect(_on_mouse_exited_SalaControl)
	$SalaControle.input_event.connect(_on_input_event_control)

	$quadro.mouse_entered.connect(_on_mouse_entered_quadro)
	$quadro.mouse_exited.connect(_on_mouse_exited_quadro)
	$quadro.input_event.connect(_on_input_event_quadro)
	
	$quarto.mouse_entered.connect(hover_quarto)
	$quarto.mouse_exited.connect(exited_quarto)
	
	
	if Dados.gravador == true:
		Dados.recepcao = true
		
	if Dados.recepcao:
		$recepcao.show()
		$recepcao.mouse_entered.connect(_on_mouse_entered_recepcao)
		$recepcao.mouse_exited.connect(_on_mouse_exited_recepcao)
		$recepcao.input_event.connect(_on_input_event_recepcao)
		
		# Spawna o primeiro inimigo
		spawnar_inimigo()

func hover_quarto():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "voltar para o quarto"
		
func exited_quarto():
	if hover_label:
		hover_label.visible = false

func voltar_quarto():
	if Dados.repeticao > 1: 
		get_tree().change_scene_to_file("res://inventario/scene/quarto_2.tscn")
	elif Dados.repeticao ==1:
		get_tree().change_scene_to_file("res://cenas/levels/quarto1.tscn")
	

func spawnar_inimigo():
	# Verifica se já atingiu o máximo
	if inimigos_spawnados >= MAX_INIMIGOS:
		print("Todos os inimigos já apareceram.")
		return
	
	# Remove instância anterior
	if is_instance_valid(inimigo_instancia):
		inimigo_instancia.queue_free()

	# Cria nova instância
	inimigo_instancia = inimigo_cena.instantiate()
	inimigos_node.add_child(inimigo_instancia)

	# Visibilidade e frente
	inimigo_instancia.visible = true
	inimigo_instancia.z_index = 999
	inimigo_instancia.scale = Vector2(1,1)
	inimigo_instancia.modulate = Color(1,1,1,1)

	# Posição aleatória dentro do viewport
	var viewport_rect = get_viewport().get_visible_rect()
	inimigo_instancia.position = Vector2(
		randf_range(100, viewport_rect.size.x - 100),
		randf_range(100, viewport_rect.size.y - 100)
	)

	# Roda animação
	var sprite = inimigo_instancia.get_node_or_null("AnimatedSprite2D")
	if sprite and sprite.sprite_frames and sprite.sprite_frames.has_animation("idle"):
		sprite.play("idle")

	# Conecta clique
	var area = inimigo_instancia.get_node_or_null("Area2D")
	if area and area.has_signal("input_event"):
		area.connect("input_event", Callable(self, "_on_inimigo_clicado"))

	# Timer de 5 segundos - AGORA APENAS DESAPARECE O INIMIGO
	if inimigo_timer == null:
		inimigo_timer = Timer.new()
		add_child(inimigo_timer)
		inimigo_timer.one_shot = true
		inimigo_timer.timeout.connect(_on_tempo_esgotado)

	inimigo_timer.start(5.0)

	inimigos_spawnados += 1  # Conta esse spawn
	print("Spawnou inimigo", inimigos_spawnados, "em:", inimigo_instancia.position)


func _on_inimigo_clicado(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		inimigo_timer.stop()
		if is_instance_valid(inimigo_instancia):
			inimigo_instancia.queue_free()
		# Spawn do próximo inimigo só se não tiver atingido o limite
		if inimigos_spawnados < MAX_INIMIGOS:
			await get_tree().create_timer(0.5).timeout
			spawnar_inimigo()
		else:
			print("Todos os inimigos já clicados.")


func _on_tempo_esgotado():
	# REMOVIDO O REINÍCIO DO JOGO
	# Agora apenas remove o inimigo e spawna o próximo
	print("Tempo acabou! Inimigo desapareceu.")
	
	if is_instance_valid(inimigo_instancia):
		inimigo_instancia.queue_free()
	
	# Spawn do próximo inimigo se não tiver atingido o limite
	if inimigos_spawnados < MAX_INIMIGOS:
		await get_tree().create_timer(0.5).timeout
		spawnar_inimigo()
	else:
		print("Todos os inimigos já foram spawnados.")


# -----------------------------
# Recepção
# -----------------------------
func _on_input_event_recepcao(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Dados.chave_control == true:
			get_tree().change_scene_to_file("res://cenas/levels/codigo.tscn")
		else:
			hover_label.text = "A porta está trancada."

func _on_mouse_exited_recepcao():
	if hover_label:
		hover_label.visible = false

func _on_mouse_entered_recepcao():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "ir para recepção"


# -----------------------------
# Quadro
# -----------------------------
func _on_mouse_entered_quadro():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Um quadro."
		await get_tree().create_timer(2).timeout
func _on_mouse_exited_quadro():
	if hover_label:
		hover_label.visible = false

func _on_input_event_quadro(_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var instancia = quadro.instantiate()
		add_child(instancia)
		
		# Mostra fala normal
		hover_falas.text = "Apesar do rosto estar borrado, ele não é estranho."
		await get_tree().create_timer(2).timeout
		hover_falas.visible = false
		
		# Marca a chave como coletada e mostra aviso de inventário
		if not Dados.chave_escritorio:
			Dados.chave_escritorio = true
			hover_label.visible = true
			print("eu funciono")  # debug
			await get_tree().create_timer(3).timeout
			hover_label.visible = false

	

# -----------------------------
# Sala de Controle
# -----------------------------
func _on_mouse_entered_SalaControl():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Sala de Controle"

func _on_mouse_exited_SalaControl():
	if hover_label:
		hover_label.visible = false

func _on_input_event_control(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Dados.chave_control == true:
			scene = "res://cenas/levels/sala_control.tscn"
			get_tree().change_scene_to_file(scene)
		else:
			hover_label.text = "A porta está trancada."


# -----------------------------
# Escritório
# -----------------------------
func _on_mouse_entered_escritorio():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Escritório"

func _on_mouse_exited_escritorio():
	if hover_label:
		hover_label.visible = false

func _on_input_event_escritorio(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Dados.chave_escritorio == true:
			scene = "res://cenas/levels/escritorio.tscn"
			get_tree().change_scene_to_file(scene)
		else:
			hover_label.text = "Está trancada"


# -----------------------------
# Luz piscando
# -----------------------------
func piscar_luz():
	piscar_luz_corrotina()

func piscar_luz_corrotina() -> void:
	var tempo_total = 3.0
	var tempo_passado = 0.0
	var intervalo = 0.5

	while tempo_passado < tempo_total:
		luz.visible = not luz.visible
		await get_tree().create_timer(intervalo).timeout
		tempo_passado += intervalo

	luz.visible = true
