extends Node2D

@onready var anim: AnimationPlayer = $AnimationPlayer

@onready var doutor: AudioStreamPlayer = $doutor
@onready var felice: AudioStreamPlayer = $felice

@onready var pause: Button = $pause
@onready var pause2: Button = $pause2

var pausado := false

var posicao_doutor := 0.0
var posicao_felice := 0.0


func _ready() -> void:
	print("=== INICIANDO CUTSCENE ===")

	Dados.gravador = true

	pause.pressed.connect(_alternar_pause)
	pause2.pressed.connect(_alternar_pause)

	if not anim.has_animation("audios"):
		print("ERRO: animação 'audios' não encontrada!")
		return

	if not anim.animation_finished.is_connected(_on_animation_finished):
		anim.animation_finished.connect(_on_animation_finished)

	anim.play("audios")

	print("Animação 'audios' iniciada!")


# =========================================================
# FUNÇÕES CHAMADAS PELO ANIMATIONPLAYER
# =========================================================

func tocar_doutor() -> void:
	if pausado:
		return

	print("ÁUDIO DOUTOR")

	doutor.play()


func tocar_felice() -> void:
	if pausado:
		return

	print("ÁUDIO FELICE")

	felice.play()


# =========================================================
# PAUSE
# =========================================================

func _alternar_pause() -> void:

	print("=== BOTÃO PAUSE ===")

	if pausado:

		# ==========================================
		# DESPAUSAR
		# ==========================================

		print("DESPAUSANDO...")

		# Continua a animação de onde parou
		anim.play()

		# Continua os áudios das posições salvas
		if posicao_doutor > 0.0:
			doutor.play(posicao_doutor)

		if posicao_felice > 0.0:
			felice.play(posicao_felice)

		pausado = false

		print("CUTSCENE DESPAUSADA")

	else:

		# ==========================================
		# PAUSAR
		# ==========================================

		print("PAUSANDO...")

		# Guarda a posição dos áudios
		if doutor.playing:
			posicao_doutor = doutor.get_playback_position()
			doutor.stop()
			print("Posição doutor: ", posicao_doutor)

		if felice.playing:
			posicao_felice = felice.get_playback_position()
			felice.stop()
			print("Posição felice: ", posicao_felice)

		# Pausa a timeline
		anim.pause()

		pausado = true

		print("CUTSCENE PAUSADA")


# =========================================================
# FIM DA ANIMAÇÃO
# =========================================================

func _on_animation_finished(anim_name: String) -> void:

	print("=== ANIMAÇÃO TERMINOU ===")
	print("Nome: ", anim_name)

	if anim_name == "audios":

		get_tree().change_scene_to_file(
			"res://cenas/levels/sala_control.tscn"
		)
