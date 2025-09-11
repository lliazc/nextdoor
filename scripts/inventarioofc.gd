extends Node2D

# Referências às áreas dos itens no inventário
@onready var item_areas: Dictionary = {
	"CodigoFase1": $CodigoFase1,
	"Receita": $receita,
	"Diagnostico": $diagnostico,
	"Tradutor": $tradutor,
	"Codigo3": $codigo3,
	"Dica": $dica,
	"CodigoF4": $codigof4   # 🔑 novo item
}
@onready var chaves = $Label

# Guarda os itens abertos na tela - AGORA SUPORTA MÚLTIPLOS
var itens_na_tela: Dictionary = {}

# Caminhos das cenas dos itens
const ITEM_CENAS: Dictionary = {
	"CodigoFase1": "res://inventario/scene/codigo_fase_1.tscn",
	"Receita": "res://inventario/scene/receita.tscn",
	"Diagnostico": "res://inventario/scene/diagnostico.tscn",
	"Tradutor": "res://inventario/scene/tradutor.tscn",
	"Codigo3": "res://inventario/scene/codigo_3.tscn",
	"Dica": "res://inventario/scene/dica.tscn",
	"CodigoF4": "res://inventario/scene/codigof_4.tscn"  # 🔑 cena do novo item
}

func _ready() -> void:
	if Dados.chave_control or Dados.chave_escritorio or Dados.chave_quarto:
		$Chave.show()
	if Dados.chave_control:
		chaves.text = "3"
	elif Dados.chave_quarto and Dados.chave_escritorio:
		chaves.text = "2"
	elif Dados.chave_quarto:
		chaves.text = " "

	# Inicialmente esconde todos os itens do inventário
	for area_node in item_areas.values():
		if area_node:
			area_node.visible = false
			area_node.input_event.connect(_on_area_input_event.bind(_get_key_from_value(area_node)))
	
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
	if Dados.codigof4 and item_areas["CodigoF4"]: item_areas["CodigoF4"].visible = true  # 🔑 adiciona visibilidade do codigof4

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
		# Se o item NÃO ESTIVER ABERTO, abre ele (mesmo com outros abertos)
		var item_scene = load(ITEM_CENAS[item_name])
		if item_scene:
			var item_instance = item_scene.instantiate()
			get_tree().root.add_child(item_instance)
			
			# Posição inicial com offset para não sobrepor outros itens
			var posicao_base = Vector2(500, 300)
			var offset = Vector2(itens_na_tela.size() * 50, itens_na_tela.size() * 30)
			item_instance.global_position = posicao_base + offset
			
			itens_na_tela[item_name] = item_instance
		else:
			push_error("Cena não encontrada para o item: " + item_name)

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
			"CodigoF4": Dados.codigof4 = true  # 🔑 seta no Dados também

func remover_item(item_nome: String) -> void:
	if item_areas.has(item_nome) and item_areas[item_nome]:
		item_areas[item_nome].visible = false
		if itens_na_tela.has(item_nome):
			if is_instance_valid(itens_na_tela[item_nome]):
				itens_na_tela[item_nome].queue_free()
			itens_na_tela.erase(item_nome)

# Função para fechar TODOS os itens abertos
func fechar_todos_itens() -> void:
	for item_name in itens_na_tela:
		if is_instance_valid(itens_na_tela[item_name]):
			itens_na_tela[item_name].queue_free()
	itens_na_tela.clear()
