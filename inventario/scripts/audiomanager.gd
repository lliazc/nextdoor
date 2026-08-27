extends Node

var sound_on = true
var bgsound_player: AudioStreamPlayer

func _ready() -> void:
	bgsound_player = AudioStreamPlayer.new()
	bgsound_player.stream = load("res://sound/suspense.mp3")
	add_child(bgsound_player)
	if sound_on:
		bgsound_player.play()
