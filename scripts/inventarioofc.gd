extends Node2D

# Referências às áreas dos itens no inventário
@onready var item_areas: Dictionary = {
	"CodigoFase1": $CodigoFase1,
	"Receita": $receita,
	"Diagnostico": $diagnostico,
	"Tradutor": $tradutor,
	"Codigo3": $codigo3,
	"Dica": $dica,
	"CodigoF4": $codigof4
}
@onready var chaves = $Label
@onready var label_item = $itens  # Label para mostrar o nome do item

# Nomes amigáveis para cada item
const NOMES_ITENS: Dictionary = {
	"CodigoFase1": "Código Fase 1",
	"Receita": "Receita Médica",
	"Diagnostico": "Diagnóstico",
	"Tradutor": "Tradutor de Códigos",
	"Codigo3": "Código Fase 3",
	"Dica": "Dica",
	"CodigoF4": "Código Fase 4"
}

# Guarda os itens abertos na tela
var itens_na_tela: Dictionary = {}
var item_hover_atual: String = ""

# Caminhos das cenas dos itens
const ITEM_CENAS: Dictionary = {
	"CodigoFase1": "res://inventario/scene/codigo_fase_1.tscn",
	"Receita": "res://inventario/scene/receita.tscn",
	"Diagnostico": "res://inventario/scene/diagnostico.tscn",
	"Tradutor": "res://inventario/scene/tradutor.tscn",
	"Codigo3": "res://inventario/scene/codigo_3.tscn",
	"Dica": "res://inventario/scene/dica.tscn",
	"CodigoF4": "res://inventario/scene/codigof_4.tscn"
}

func _ready() -> void:
	# Configuração inicial das chaves
	if Dados.chave_control or Dados.chave_escritorio or Dados.chave_quarto:
		$Chave.show()
	else:
		$Chave.hide()
	if Dados.chave_control:
		chaves.text = "3"
	elif Dados.chave_quarto and Dados.chave_escritorio:
		chaves.text = "2"
	elif Dados.chave_quarto:
		chaves.text = " "
		
	if Dados.gravador:
		$gravador.show()
	else:
		$gravador.hide()

	# Inicialmente esconde todos os itens do inventário e configura os signals
	for area_node in item_areas.values():
		if area_node:
			area_node.visible = false
			area_node.input_event.connect(_on_area_input_event.bind(_get_key_from_value(area_node)))
			area_node.mouse_entered.connect(_on_area_mouse_entered.bind(_get_key_from_value(area_node)))
			area_node.mouse_exited.connect(_on_area_mouse_exited)
	
	# Configura a label de hover
	if label_item:
		label_item.visible = false
		label_item.text = ""
	
	_atualizar_visibilidade_itens()

func _get_key_from_value(target_node: Node) -> String:
	for key in item_areas:
		if item_areas[key] == target_node:
			return key
	return ""

func _atualizar_visibilidade_itens() -> void:
	if Dados.codfase1 and item_areas["CodigoFase1"]: item_areas["CodigoFase1"].visible = true
	if Dados.receitaf3 and item_areas["Receita"]: item_areas["Receita"].visible = true
	if Dados.diag and item_areas["Diagnostico"]: item_areas["Diagnostico"].visible = true
	if Dados.tradutor and item_areas["Tradutor"]: item_areas["Tradutor"].visible = true
	if Dados.codfase3 and item_areas["Codigo3"]: item_areas["Codigo3"].visible = true
	if Dados.dica and item_areas["Dica"]: item_areas["Dica"].visible = true
	if Dados.codigof4 and item_areas["CodigoF4"]: item_areas["CodigoF4"].visible = true

# Hover - Mouse entra na área
func _on_area_mouse_entered(item_name: String) -> void:
	if label_item and item_areas[item_name] and item_areas[item_name].visible:
		item_hover_atual = item_name
		label_item.text = NOMES_ITENS.get(item_name, item_name)
		label_item.visible = true
		
		# Posiciona o label próximo ao mouse
		label_item.global_position = get_global_mouse_position() + Vector2(20, 20)

# Hover - Mouse sai da área
func _on_area_mouse_exited() -> void:
	if label_item:
		label_item.visible = false
		label_item.text = ""
		item_hover_atual = ""

# Atualiza a posição do label enquanto o mouse se move
func _process(delta: float) -> void:
	if label_item and label_item.visible and item_hover_atual != "":
		label_item.global_position = get_global_mouse_position() + Vector2(20, 20)

func _on_area_input_event(viewport: Viewport, event: InputEvent, shape_idx: int, item_name: String) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_toggle_item(item_name)

func _toggle_item(item_name: String) -> void:
	# Se o item JÁ ESTIVER ABERTO, fecha ele
	if itens_na_tela.has(item_name):
		if is_instance_valid(itens_na_tela[item_name]):
			itens_na_tela[item_name].queue_free()
		itens_na_tela.erase(item_name)
	else:
		# Se o item NÃO ESTIVER ABERTO, abre ele
		var item_scene = load(ITEM_CENAS[item_name])
		if item_scene:
			var item_instance = item_scene.instantiate()
			get_tree().root.add_child(item_instance)
			
			# CENTRALIZAR NA TELA PARA CENAS 1920x1080
			var viewport_size = get_viewport().get_visible_rect().size
			var scene_size = Vector2(1920, 1080)
			
			# Calcula a posição centralizada
			var centered_position = Vector2(
				(viewport_size.x - scene_size.x) / 2,
				(viewport_size.y - scene_size.y) / 2
			)
			
			item_instance.global_position = centered_position
			itens_na_tela[item_name] = item_instance

func adicionar_item(item_nome: String) -> void:
	if item_areas.has(item_nome) and item_areas[item_nome]:
		item_areas[item_nome].visible = true
		match item_nome:
			"CodigoFase1": Dados.codfase1 = true
			"Receita": Dados.receitaf3 = true
			"Diagnostico": Dados.diag = true
			"Tradutor": Dados.tradutor = true
			"Codigo3": Dados.codfase3 = true
			"Dica": Dados.dica = true
			"CodigoF4": Dados.codigof4 = true

func remover_item(item_nome: String) -> void:
	if item_areas.has(item_nome) and item_areas[item_nome]:
		item_areas[item_nome].visible = false
		if itens_na_tela.has(item_nome):
			if is_instance_valid(itens_na_tela[item_nome]):  # 👈 Corrigido aqui
				itens_na_tela[item_nome].queue_free()
			itens_na_tela.erase(item_nome)

# Função para fechar TODOS os itens abertos
func fechar_todos_itens() -> void:
	for item_name in itens_na_tela:
		if is_instance_valid(itens_na_tela[item_name]):
			itens_na_tela[item_name].queue_free()
	itens_na_tela.clear()

# Chamado quando o inventário está fechando
func _on_inventario_fechando():
	fechar_todos_itens()
