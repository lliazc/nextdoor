extends Area2D

@onready var gaveta = $GavetaComChaveFase1
@onready var collision_shape = $CollisionShape2D
@onready var hover_label = $Label

func _ready():
	# Configura o papel
	if Dados.codfase1:
		$papel.hide()
	else:
		$papel.show()
	
	# Configura a chave - só some se foi coletada (PERMANENTEMENTE)
	if Dados.chave_quarto:
		$chave.hide()
	else:
		$chave.show()
	
	if gaveta:
		gaveta.visible = true

	if hover_label:
		hover_label.visible = false
		
	$papel.mouse_entered.connect(_on_mouse_entered_papel)
	$papel.mouse_exited.connect(_on_mouse_exited_papel)
	$papel.input_event.connect(_on_input_event_papel)
	
	$remedios.mouse_entered.connect(_on_mouse_entered_remedios)
	$remedios.mouse_exited.connect(_on_mouse_exited_remedios)
	
	$chave.mouse_entered.connect(_on_mouse_entered_chave)
	$chave.mouse_exited.connect(_on_mouse_exited_chave)
	$chave.input_event.connect(_on_input_event_chave)

func _on_input_event_papel(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.codfase1 = true
		$papel.hide()

func _on_input_event_chave(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Dados.chave_quarto = true  # 👈 Fica true PARA SEMPRE
		$chave.hide()  # 👈 Some PARA SEMPRE
		Dados.chave_reset = true
		if hover_label:
				hover_label.text = "Chave coletada!"
				await get_tree().create_timer(1.5).timeout
				hover_label.visible = false

func _on_mouse_entered_chave():
	if hover_label and not Dados.chave_quarto:
		hover_label.visible = true
		hover_label.text = "Uma chave."

# ... resto do código igual ...
func _on_mouse_exited_chave():
	if hover_label:
		hover_label.visible = false

# --- REMÉDIOS ---
func _on_mouse_entered_remedios():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Remédios.."

func _on_mouse_exited_remedios():
	if hover_label:
		hover_label.visible = false

# --- PAPEL HOVER ---
func _on_mouse_entered_papel():
	if hover_label:
		hover_label.visible = true
		hover_label.text = "Nada importante."

func _on_mouse_exited_papel():
	if hover_label:
		hover_label.visible = false

# --- FECHAR GAVETA ---
func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_global_mouse_position()
		var space_state = get_world_2d().direct_space_state
		var query = PhysicsPointQueryParameters2D.new()
		query.position = mouse_pos
		query.collision_mask = self.collision_layer  # usa a layer do próprio Area2D
		query.collide_with_areas = true
		query.collide_with_bodies = false
		
		var results = space_state.intersect_point(query)
		var clicou_na_gaveta = false
		
		for result in results:
			if result.collider == self:
				clicou_na_gaveta = true
				break
		
		if not clicou_na_gaveta:
			_fechar_gaveta()

func _fechar_gaveta():
	if Dados.repeticao >= 2:
		get_tree().change_scene_to_file("res://inventario/scene/quarto_2.tscn")
	elif Dados.repeticao == 1:
		get_tree().change_scene_to_file("res://cenas/levels/quarto1.tscn")
