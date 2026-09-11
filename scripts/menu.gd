extends Node2D
@onready var btn_creditos = $Control/creditos
@onready var btn_inicio = $Control/iniciar

func _ready() -> void:
	Audiomanager.bgsound_player.play()
	btn_creditos.pressed.connect(creditos_pressed)
	btn_inicio.pressed.connect(inicio_pressed)
	
func creditos_pressed():
	get_tree().change_scene_to_file("res://inventario/scene/creditos.tscn")
	
func inicio_pressed():
	get_tree().change_scene_to_file("res://cutscene/cena1/scene/cena_1.tscn")
	
