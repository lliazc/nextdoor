extends Node2D

# Botão do inventário que abre o item
@onready var codigo_fase1_button = $CodigoFase1Button  

# Caminho da cena do item
const ITEM_CENAS = {
	"CódigoFase1": "res://inventario/scene/codigo_fase_1.tscn"
}

func _ready():
	# Conecta o botão ao método de abrir o item
	codigo_fase1_button.pressed.connect(Callable(self, "abrir_codigo_fase1"))

func abrir_codigo_fase1() -> void:
	abrir_item("CódigoFase1")

func abrir_item(item_name: String) -> void:
	var scene_path = ITEM_CENAS.get(item_name, "")
	if scene_path == "":
		print("Item não encontrado")
		return

	var item_scene = load(scene_path).instantiate()
	if not item_scene:
		print("Erro: não foi possível instanciar o item")
		return

	get_tree().root.add_child(item_scene)
	item_scene.global_position = Vector2(500, 300)
