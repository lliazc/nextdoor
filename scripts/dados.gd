extends Node

# Suas variáveis existentes
var repeticao = 1
var cutscene_vista: bool = false
var chave_quarto = false
var chave_escritorio = false
var chave_control = false
var codfase1 = false
var dica = false
var receitaf3 = false
var diag = false
var tradutor = false
var gravador = false
var codfase3 = false
var visao1 = true
var codigof4 = false
var senha = "esquizofrênia"
var esc_senha = "clozapina"  # Corrigi o nome da variável
var chave_reset = false 
var recepcao = false

# Variáveis para controle do inventário
var inventario_aberto = false
var inventario_instancia = null
var inventario_cena = preload("res://cenas/inventario.tscn")

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	# VERIFICA SE PRECISA RESETAR OS ITENS
	if repeticao >= 2:
		resetar_itens()
		print("Itens resetados - Segunda vez no jogo")
	
	if gravador == true:
		print("to true ops rs")

func resetar_itens():
	recepcao = false
	chave_quarto = false
	chave_escritorio = false
	chave_control = false
	codfase1 = false
	dica = false
	receitaf3 = false
	diag = false
	tradutor = false
	gravador = false
	codfase3 = false
	codigof4 = false
	# Reseta a visão também se necessário
	visao1 = true
	print("Todos os itens foram resetados para false")

# Função para verificar senha principal
func verificar_senha_avancada(input: String) -> bool:
	var input_limpo = input.strip_edges().to_lower()
	var senha_limpa = senha.strip_edges().to_lower()
	
	var variacoes_validas = [
		senha_limpa,
		senha_limpa.replace("ê", "e"),
		"esquizofrenia"
	]
	
	return variacoes_validas.has(input_limpo)

# Função para verificar senha do escritório
func verificar_esc_senha_avancada(input: String) -> bool:
	var input_limpo = input.strip_edges().to_lower()
	var senha_limpa = esc_senha.strip_edges().to_lower()
	
	var variacoes_validas = [
		senha_limpa,
		"clozapina",
		"clozapina",  # Já em minúsculo
		"clozapina"   # Para garantir
	]
	
	return variacoes_validas.has(input_limpo)

# Controle do inventário
func _input(event):
	if Input.is_action_just_pressed("inventario"):
		toggle_inventario()

func toggle_inventario():
	if inventario_aberto:
		fechar_inventario()
	else:
		abrir_inventario()

func abrir_inventario():
	if inventario_aberto:
		return
	
	inventario_instancia = inventario_cena.instantiate()
	get_tree().root.add_child(inventario_instancia)
	inventario_aberto = true
	print("Inventário aberto")

func fechar_inventario():
	if not inventario_aberto:
		return
	
	# Verifica se a instância ainda é válida antes de usar
	if inventario_instancia and is_instance_valid(inventario_instancia):
		# Fecha todos os itens abertos antes de fechar o inventário
		if inventario_instancia.has_method("fechar_todos_itens"):
			inventario_instancia.fechar_todos_itens()
		
		inventario_instancia.queue_free()
	
	# Limpa a variável independentemente do estado
	inventario_instancia = null
	inventario_aberto = false
	print("Inventário fechado")

# Função adicional para segurança
func force_close_inventario():
	if inventario_aberto:
		fechar_inventario()
		
