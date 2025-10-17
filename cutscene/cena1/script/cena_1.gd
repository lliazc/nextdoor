extends Node2D

@onready var anim = $AnimationPlayer

func _ready() -> void:
	Dados.resetar_itens()
	anim.animation_finished.connect(_on_animation_finished)
	anim.play("instruções")

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if anim.current_animation == "cutscene" and anim.is_playing():
			# Pula 2 segundos na cutscene
			anim.advance(2.0)

func _on_animation_finished(anim_name: String):
	if anim_name == "instruções":
		anim.play("cutscene")
	elif anim_name == "cutscene":
		get_tree().change_scene_to_file("res://cenas/levels/quarto1.tscn")
