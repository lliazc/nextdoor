extends Node2D
@onready var label = $Area2D/Label
@onready var falas = $Area2D/Labelfalas

var quadro_girado = false

func _ready():
	$Area2D/frente.show()
	$Area2D/comchave.hide()
	$Area2D/chave.hide()
	
	# Conecta os sinais
	$Area2D/girar.input_event.connect(_on_input_event_girar)
	$Area2D/girar.mouse_entered.connect(_on_mouse_entered_)
	$Area2D/girar.mouse_exited.connect(_on_mouse_exited)
	$Area2D/chave.input_event.connect(_on_input_event_chave)
	$Area2D/chave.mouse_exited.connect(_on_mouse_exited_chave)

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Verifica se clicou em alguma área do quadro usando física
		var space_state = get_world_2d().direct_space_state
		var query = PhysicsPointQueryParameters2D.new()
		query.position = get_global_mouse_position()
		query.collide_with_areas = true
		query.collide_with_bodies = false
		
		var results = space_state.intersect_point(query)
		var clicou_no_quadro = false
		
		# Lista de áreas que fazem parte do quadro
		var areas_do_quadro = [$Area2D/girar, $Area2D/chave]
		
		for result in results:
			for area in areas_do_quadro:
				if result.collider == area:
					clicou_no_quadro = true
					break
			if clicou_no_quadro:
				break
		
		# Se não clicou em nenhuma área do quadro, fecha a cena
		if not clicou_no_quadro:
			queue_free()

func _on_mouse_entered_():
	label.visible = true 
	label.text = "Clique aqui para girar"
	
func _on_mouse_exited():
	label.visible = false

func _on_mouse_exited_chave():
	label.visible = false
	
func _on_input_event_girar(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if not quadro_girado:
			# Gira o quadro - mostra a parte de trás
			$Area2D/frente.hide()
			$Area2D/comchave.show()
			
			# Se a chave não foi coletada, mostra a área da chave
			if not Dados.chave_escritorio:
				$Area2D/chave.show()
			
			quadro_girado = true			
		else:
			# Volta o quadro para frente
			$Area2D/frente.show()
			$Area2D/comchave.hide()
			$Area2D/chave.hide()
			quadro_girado = false

func _on_input_event_chave(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if quadro_girado and not Dados.chave_escritorio:
			# Coleta a chave
			Dados.chave_escritorio = true
			$Area2D/chave.hide()
			
			falas.text = "Agora posso usar esta chave em outro lugar..."
			await get_tree().create_timer(3.0).timeout
			falas.text = ""
