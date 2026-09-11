extends Node2D

@export var scene_to_load: String = "res://cutscene/corredor/cutscene_corredor.tscn"
@export var cena_corredor_normal: String = "res://cenas/corredor.tscn"

@onready var hover_label: Label = $Label
@onready var falas: Label = $Node/Labelfalas


func _ready() -> void:
	Dados.voltarquarto= true
	# Só mostra a fala na primeira vez
	if not Dados.cutscene_vista:
		Dados.cutscene_vista = true

		falas.visible = true
		falas.modulate.a = 0.0
		falas.text = "Não sei que quarto é esse..."

		await fade_in(falas, 1.0)
		await get_tree().create_timer(2.0).timeout

		falas.text = "Não sei que quarto é esse... Mas ele ainda assim é muito familiar."

		await fade_in(falas, 1.0)
		await get_tree().create_timer(3.0).timeout

		await fade_out(falas, 1.0)

	# Fala de repetição
	if Dados.repeticao >= 2:
		falas.text = "Eu já estive nesse quarto, parece que eu estou vivendo um looping!"
		falas.modulate.a = 0.0

		await fade_in(falas, 1.0)
		await get_tree().create_timer(3.0).timeout
		await fade_out(falas, 1.0)

	# Conexão dos sinais dos objetos interativos
	$mala.mouse_entered.connect(_on_mouse_entered)
	$mala.mouse_exited.connect(_on_mouse_exited)

	$gaveta.mouse_entered.connect(_on_mouse_entered)
	$gaveta.mouse_exited.connect(_on_mouse_exited)

	$porta.mouse_entered.connect(_on_mouse_entered)
	$porta.mouse_exited.connect(_on_mouse_exited)
	$porta.input_event.connect(_on_porta_input_event)


func _on_mouse_entered() -> void:
	if hover_label:
		await fade_in(hover_label, 0.5)


func _on_mouse_exited() -> void:
	if hover_label:
		await fade_out(hover_label, 0.5)


func _on_porta_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	# Verifica se foi um clique com o botão esquerdo do mouse
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		mudar_de_cena()


func mudar_de_cena() -> void:
	# Evita chamar get_tree() caso o nó não esteja mais na árvore de cena
	if not is_inside_tree():
		return

	var destino: String = ""

	if Dados.voltarquarto:
		destino = cena_corredor_normal
	elif scene_to_load != "":
		destino = scene_to_load

	if destino != "":
		# Usa call_deferred para agendar a troca de cena no final do frame sem retornar null
		get_tree().call_deferred("change_scene_to_file", destino)


func fade_in(label: Label, duration: float) -> void:
	label.visible = true
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 1.0, duration)
	await tween.finished


func fade_out(label: Label, duration: float) -> void:
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 0.0, duration)
	await tween.finished
	label.visible = false
