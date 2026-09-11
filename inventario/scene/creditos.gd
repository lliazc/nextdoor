extends Node2D
@onready var btn_menu = $menu

func _ready() -> void:
	btn_menu.pressed.connect(voltar_menu)
func voltar_menu():
	get_tree().change_scene_to_file("res://inventario/scene/menu.tscn")
