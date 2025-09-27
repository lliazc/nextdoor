extends Node2D

@export var scene_to_load: String = "res://cutscene/corredor/cutscene_corredor.tscn"
@onready var hover_label: Label = $Label
@onready var falas: Label = $Node/Labelfalas

func _ready():	# só mostra o "não sei que quarto..." na primeira vez
	if not Dados.cutscene_vista:
		Dados.cutscene_vista = true  # marca como já vista
		
		falas.visible = true
		falas.modulate.a = 0.0
		falas.text = "Não sei que quarto é esse..."
		await fade_in(falas, 1.0)
		await get_tree().create_timer(2).timeout
		falas.text = "Não sei que quarto é esse... Mas ele ainda assim é muito familiar."
		await fade_in(falas, 1.0)
		await get_tree().create_timer(3).timeout
		await fade_out(falas, 1.0)
	
	# mas se for repetição, mostra essa fala
	if Dados.repeticao >= 2:
		falas.text = "Eu já estive nesse quarto, parece que eu estou vivendo um looping!"
		falas.modulate.a = 0.0
		await fade_in(falas, 1.0)
		await get_tree().create_timer(3).timeout
		await fade_out(falas, 1.0)

	
	$mala.mouse_entered.connect(_on_mouse_entered)
	$mala.mouse_exited.connect(_on_mouse_exited)
	$mala.input_event.connect(_on_input_event)

	$gaveta.mouse_entered.connect(_on_mouse_entered)
	$gaveta.mouse_exited.connect(_on_mouse_exited)
	$gaveta.input_event.connect(_on_input_event)

	$porta.mouse_entered.connect(_on_mouse_entered)
	$porta.mouse_exited.connect(_on_mouse_exited)
	$porta.input_event.connect(_on_input_event)

func _on_mouse_entered():
	if hover_label:
		await fade_in(hover_label, 0.5)

func _on_mouse_exited():
	if hover_label:
		await fade_out(hover_label, 0.5)

func _on_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if scene_to_load != "res://cutscene/corredor/cutscene_corredor.tscn":
			get_tree().change_scene_to_file("res://cutscene/corredor/cutscene_corredor.tscn")


# Funções auxiliares de fade
func fade_in(label: Label, duration: float) -> void:
	label.visible = true
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 1.0, duration)
	await tween.finished

func fade_out(label: Label, duration: float) -> void:
	var tween = create_tween()
	tween.tween_property(label, "modulate:a", 0.0, duration)
	await tween.finished
	label.visible = false
