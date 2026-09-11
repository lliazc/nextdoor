extends Node2D
@onready var hover_label = $Label
@onready var hover_falas = $Labelfalas

@onready var codigo_cena = preload("res://cenas/codigo_text (1).tscn")  # Pré-carregar a cena

func _ready() -> void:
	Dados.final = true

	hover_falas.visible = false
	$Area2D.mouse_entered.connect(_on_mouse_entered)
	$Area2D.mouse_exited.connect(_on_mouse_exited)
	$Area2D.input_event.connect(_on_input_event)  # Adicionar a função como parâmetro

func _on_mouse_entered():
	hover_label.visible = true
	hover_label.text = "Clique aqui para sair"
	
func _on_mouse_exited():
	hover_label.visible = false
	
func _on_input_event(_viewport, event, _shape_idx):
	if Dados.recepcao == true and Dados.final == true and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var instancia = codigo_cena.instantiate() 
		get_parent().add_child(instancia) 
		await get_tree().create_timer(3).timeout
		hover_falas.visible = true
		hover_falas.text = "Preciso colocar um código."
		await get_tree().create_timer(3.0).timeout
		hover_falas.text = "Talvez os papeis que eu encontrei durante o caminho tenha a resposta."
		await  get_tree().create_timer(3).timeout
		hover_label.visible = true
		hover_label.text = "Use os códigos em ordem cronológica para conseguir desvendar"
