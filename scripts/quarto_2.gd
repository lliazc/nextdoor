extends Node2D

@export var scene_to_load: String = "res://cutscene/corredor/cutscene_corredor.tscn"
@onready var hover_label: Label = $Label
@onready var visao1 = $visao1
@onready var visao2 = $visao2

func _ready() -> void:
	hover_label.visible = false
	
	# define a visão inicial com base no que está salvo em Dados
	if Dados.visao1:
		visao1.visible = true
		visao2.visible = false
	else:
		visao1.visible = false
		visao2.visible = true
	
	# mudar visão a partir da visao1
	$visao1/mudarvisao.mouse_entered.connect(_on_mouse_entered_visao2)
	$visao1/mudarvisao.mouse_exited.connect(_on_mouse_exited_visao2)
	$visao1/mudarvisao.input_event.connect(_on_input_event_visao2)
	
	$visao1/porta.mouse_entered.connect(_on_mouse_entered)
	$visao1/porta.input_event.connect(_on_input_event)
	$visao1/porta.mouse_exited.connect(_on_mouse_exited)
	
	# mudar visão a partir da visao2
	$visao2/mudarvisao.mouse_entered.connect(_on_mouse_entered_visao1)
	$visao2/mudarvisao.mouse_exited.connect(_on_mouse_exited_visao1)
	$visao2/mudarvisao.input_event.connect(_on_input_event_visao1)
	
	# interações da visao1
	for nome in ["mala", "gaveta", "porta"]:
		var node = visao1.get_node_or_null(nome)
		if node:
			node.mouse_entered.connect(_on_mouse_entered)
			node.mouse_exited.connect(_on_mouse_exited)
			node.input_event.connect(_on_input_event)

# ======= TROCA DE VISÃO ========

func _on_input_event_visao2(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.visao1 = false
		visao1.visible = false
		visao2.visible = true
		print("Agora estou na visão 2")

func _on_input_event_visao1(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.visao1 = true
		visao1.visible = true
		visao2.visible = false
		print("Agora estou na visão 1")

# ======= HOVER ========

func _on_mouse_entered_visao2():
	hover_label.visible = true
	hover_label.text = "Olhar para o outro lado do quarto"

func _on_mouse_exited_visao2():
	hover_label.visible = false

func _on_mouse_entered_visao1():
	hover_label.visible = true
	hover_label.text = "Olhar para este lado do quarto"

func _on_mouse_exited_visao1():
	hover_label.visible = false

func _on_mouse_entered():
	hover_label.visible = true
	hover_label.text = "Tudo está trancado..."
	if Dados.chave_quarto == true:
		hover_label.text = "Sair do quarto"

	

func _on_mouse_exited():
	hover_label.visible = false

# ======= PORTA ========

func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Dados.chave_quarto == true:
				get_tree().change_scene_to_file("res://cutscene/corredor/cutscene_corredor.tscn")
				
		else:
			hover_label.visible = true
			hover_label.text = "Tudo está trancado..."
