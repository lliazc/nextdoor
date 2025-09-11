extends Node2D

@onready var hover_label = $Label

func _ready() -> void:
	if Dados.gravador:
		$areagaveta/gravador.hide()
	if Dados.tradutor:
		$areagaveta/tradutor.hide()
	# Gravador
	$areagaveta/gravador.mouse_exited.connect(_on_mouse_exited_gravador)
	$areagaveta/gravador.input_event.connect(_on_input_event_gravador)
	$areagaveta/gravador.mouse_entered.connect(_on_mouse_entered_gravador)

	# Tradutor
	$areagaveta/tradutor.mouse_exited.connect(_on_mouse_exited_tradutor)
	$areagaveta/tradutor.input_event.connect(_on_input_event_tradutor)
	$areagaveta/tradutor.mouse_entered.connect(_on_mouse_entered_tradutor)

	# Habilitar processamento de input para detectar cliques fora
	set_process_input(true)

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var space_state = get_world_2d().direct_space_state
		var query = PhysicsPointQueryParameters2D.new()
		query.position = get_global_mouse_position()
		query.collision_mask = 1
		query.collide_with_areas = true
		query.collide_with_bodies = false
		
		var results = space_state.intersect_point(query)
		var clicou_na_gaveta = false
		
		for result in results:
			if result.collider == $areagaveta \
			or result.collider == $areagaveta/gravador \
			or result.collider == $areagaveta/tradutor:
				clicou_na_gaveta = true
				break
		
		if not clicou_na_gaveta:
			get_tree().change_scene_to_file("res://cenas/levels/sala_control.tscn")

# ========================
# GRAVADOR
# ========================
func _on_mouse_entered_gravador():
	hover_label.visible = true 
	hover_label.text = "Um gravador..."

func _on_mouse_exited_gravador():
	hover_label.visible = false

func _on_input_event_gravador(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.gravador = true
		get_tree().change_scene_to_file("res://cutscene/control/scene/cutscene_control.tscn")
		$areagaveta/gravador.hide()
# ========================
# TRADUTOR
# ========================
func _on_mouse_entered_tradutor():
	hover_label.visible = true 
	hover_label.text = "Paree um tradutor"

func _on_mouse_exited_tradutor():
	hover_label.visible = false

func _on_input_event_tradutor(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.tradutor = true
		$areagaveta/tradutor.visible = false  # esconde o item
		hover_label.visible = true
		hover_label.text = "Esse papel traduz todos os códigos que eu vi."
		await get_tree().create_timer(3).timeout
		hover_label.visible = false
		print("Tradutor coletado!")
		$areagaveta/tradutor.hide()
