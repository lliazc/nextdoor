extends Node2D

@onready var label = $Area2D/Label
@onready var falas = $Area2D/Labelfalas
@onready var chave = $Area2D/frente/comchave/chave
@onready var btn_girar = $Area2D/Control/girar
@onready var anim = $anim
@onready var quadro = $Area2D

var quadro_girado := false


func _ready():
	if Dados.chave_escritorio == true:
		chave.hide()
	label.hide()
	chave.hide()

	btn_girar.pressed.connect(btn_gira)
	chave.pressed.connect(chave_btn)


func btn_gira():
	quadro_girado = true
	if Dados.chave_escritorio == true:
		chave.hide()
	else :
		chave.show()
	btn_girar.hide()
	anim.play("flip_card")


func chave_btn():
	print("aqui eu funciono")
	Dados.chave_escritorio = true
	chave.hide()


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			var posicao_mouse = get_global_mouse_position()

			# Se clicou no botão GIRAR, não fecha a cena
			if btn_girar.visible and btn_girar.get_global_rect().has_point(posicao_mouse):
				return

			# Se clicou no botão CHAVE, não fecha a cena
			if chave.visible and chave.get_global_rect().has_point(posicao_mouse):
				return

			# Verifica se clicou dentro do Area2D do quadro
			var space_state = get_world_2d().direct_space_state

			var query = PhysicsPointQueryParameters2D.new()
			query.position = posicao_mouse
			query.collide_with_areas = true
			query.collide_with_bodies = false

			var resultados = space_state.intersect_point(query)

			for resultado in resultados:
				if resultado.collider == $Area2D:
					return

			# Não clicou no quadro nem nos botões
			queue_free()

func _on_mouse_entered_():
	label.show()
	label.text = "Clique aqui para girar"


func _on_mouse_exited():
	label.hide()


func _on_mouse_exited_chave():
	label.hide()
