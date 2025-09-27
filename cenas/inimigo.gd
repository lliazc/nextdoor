extends CharacterBody2D

signal inimigo_removido  # Sinal personalizado emitido ao clicar no inimigo

func _ready():
	# Conecta o evento de clique da área interativa
	$Area2D.input_event.connect(_on_input_event)

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		emit_signal("inimigo_removido")  # Emite sinal para o gerenciador
		queue_free()  # Remove o inimigo da cena
