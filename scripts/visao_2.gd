extends Node2D

@onready var hover_label = $"../Label"
@onready var visao1 = $"../visao1"
@onready var visao2 = $"."

func _ready() -> void:
	Dados.repeticao +=1
	hover_label.visible = false
	$gaveta.mouse_entered.connect(_on_mouse_entered_gaveta)
	$gaveta.mouse_exited.connect(_on_mouse_exited_gaveta)
	$gaveta.input_event.connect(_on_input_event_gaveta)
	
	$papel.input_event.connect(_on_input_event_papel)
	$papel.mouse_entered.connect(_on_mouse_entered_papel)
	$papel.mouse_exited.connect(_on_mouse_exited_papel)
	
	$mudarvisao.mouse_entered.connect(_on_mouse_entered_visao2)
	$mudarvisao.mouse_exited.connect(_on_mouse_exited_visao2)
	$mudarvisao.input_event.connect(_on_input_event_visao2)
func _on_mouse_entered_papel():
	hover_label.visible = true
	hover_label.text = "Um papel, parece ser importante."

func _on_mouse_exited_papel():
	hover_label.visible = false 
	
func _on_input_event_papel(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		$QuartoFase6SemPapel.show()
		$QuartoFase6ComPapel.hide()
		hover_label.visible = true 
		hover_label.text = "O item está no seu inventário."
		Dados.codfase1 = true
		$papel.hide()

func _on_mouse_entered_gaveta():
	hover_label.visible = true
	hover_label.text = "Uma gaveta."
	
func _on_mouse_exited_gaveta():
	hover_label.visible = false
	
func _on_input_event_gaveta(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_tree().change_scene_to_file("res://objetos/scene/gaveta.tscn")
		
func _on_input_event_visao2(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		visao2.visible = false
		visao1.visible = true
		Dados.visao1 = true
		print("eu funciono tbm haha")

func _on_mouse_entered_visao2():
	hover_label.visible = true
	hover_label.text = "Olhar para o outro lado do quarto"
func _on_mouse_exited_visao2():
	if hover_label:
		hover_label.visible = false
