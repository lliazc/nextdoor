extends Area2D

var dragging := false
var offset := Vector2.ZERO


func _ready() -> void:
	input_pickable = true


func _input_event(
	viewport: Viewport,
	event: InputEvent,
	shape_idx: int
) -> void:

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:

				# Impede que o clique continue para outro item
				viewport.set_input_as_handled()

				# Coloca este item na frente
				colocar_item_na_frente()

				# Começa o arraste
				dragging = true

				offset = (
					global_position
					- get_global_mouse_position()
				)


func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton:

		if (
			event.button_index == MOUSE_BUTTON_LEFT
			and not event.pressed
		):

			dragging = false


func _process(_delta: float) -> void:

	if dragging:

		global_position = (
			get_global_mouse_position()
			+ offset
		)


func colocar_item_na_frente() -> void:

	var itens = get_tree().get_nodes_in_group("item_inventario")

	var maior_z := z_index

	for item in itens:

		if item != self:

			if item.z_index > maior_z:
				maior_z = item.z_index

	z_index = maior_z + 1
