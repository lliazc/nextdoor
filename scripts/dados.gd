extends Node

# ============================================================
# VARIÁVEIS DO JOGO
# ============================================================
var voltarquarto = false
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
var codigof4 = false

var visao1 = true

var senha = "esquizofrênia"

var final = false

var esc_cena = false
var esc_senha = "clozapina"
var esc_var = false

var chave_reset = false
var recepcao = false


# ============================================================
# CONTROLE DO INVENTÁRIO
# ============================================================

var inventario_aberto: bool = false
var inventario_instancia = null

var inventario_cena = preload(
	"res://cenas/inventario.tscn"
)


# ============================================================
# READY
# ============================================================

func _ready() -> void:

	# Permite que o Global continue funcionando
	# mesmo quando o jogo estiver pausado
	process_mode = Node.PROCESS_MODE_ALWAYS


	# --------------------------------------------------------
	# VERIFICA SE PRECISA RESETAR OS ITENS
	# --------------------------------------------------------

	if repeticao >= 2:

		resetar_itens()

		print("Itens resetados - Segunda vez no jogo")


	# --------------------------------------------------------
	# TESTE DO GRAVADOR
	# --------------------------------------------------------

	if gravador == true:

		print("to true ops rs")


# ============================================================
# RESETAR ITENS
# ============================================================

func resetar_itens() -> void:

	recepcao = false
	voltarquarto = false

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

	esc_var = false

	# Reseta a visão
	visao1 = true

	print("Todos os itens foram resetados para false")


# ============================================================
# VERIFICAR SENHA PRINCIPAL
# ============================================================

func verificar_senha_avancada(input: String) -> bool:

	var input_limpo = input.strip_edges().to_lower()

	var senha_limpa = senha.strip_edges().to_lower()


	var variacoes_validas = [
		senha_limpa,
		senha_limpa.replace("ê", "e"),
		"esquizofrenia"
	]


	return variacoes_validas.has(input_limpo)


# ============================================================
# VERIFICAR SENHA DO ESCRITÓRIO
# ============================================================

func verificar_esc_senha_avancada(input: String) -> bool:

	var input_limpo = input.strip_edges().to_lower()

	var senha_limpa = esc_senha.strip_edges().to_lower()


	var variacoes_validas = [
		senha_limpa,
		"clozapina"
	]


	return variacoes_validas.has(input_limpo)


# ============================================================
# INPUT
# ============================================================

func _input(event: InputEvent) -> void:

	# A ação "inventario" será configurada
	# para a tecla E no Project Settings > Input Map

	if Input.is_action_just_pressed("inventario"):

		toggle_inventario()


# ============================================================
# ABRIR / FECHAR INVENTÁRIO
# ============================================================

func toggle_inventario() -> void:

	if inventario_aberto:

		fechar_inventario()

	else:

		abrir_inventario()


# ============================================================
# ABRIR INVENTÁRIO
# ============================================================

func abrir_inventario() -> void:

	# Evita abrir duas vezes

	if inventario_aberto:

		return


	# Cria uma nova instância do inventário

	inventario_instancia = inventario_cena.instantiate()


	# Coloca o inventário na tela

	get_tree().root.add_child(
		inventario_instancia
	)


	# Marca como aberto

	inventario_aberto = true


	print("Inventário aberto")


# ============================================================
# FECHAR INVENTÁRIO
# ============================================================

func fechar_inventario() -> void:

	# Se já estiver fechado, não faz nada

	if not inventario_aberto:

		return


	# Verifica se a instância ainda existe

	if (
		inventario_instancia
		and is_instance_valid(inventario_instancia)
	):

		# Fecha todos os itens grandes que estiverem abertos

		if inventario_instancia.has_method(
			"fechar_todos_itens"
		):

			inventario_instancia.fechar_todos_itens()


		# Remove o inventário

		inventario_instancia.queue_free()


	# Limpa a referência

	inventario_instancia = null

	inventario_aberto = false


	print("Inventário fechado")


# ============================================================
# FECHAR INVENTÁRIO FORÇADAMENTE
# ============================================================

func force_close_inventario() -> void:

	if inventario_aberto:

		fechar_inventario()
