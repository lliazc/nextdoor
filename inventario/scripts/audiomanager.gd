extends Node

var sound_on = false 
var open = false 
var closing = false 

var bgsound_player: AudioStreamPlayer 
var openin_door: AudioStreamPlayer 
var closing_door: AudioStreamPlayer 


func _ready() -> void: 

	bgsound_player = AudioStreamPlayer.new() 
	bgsound_player.stream = load("res://sound/suspense.mp3")
	bgsound_player.volume_db = -11.0
	add_child(bgsound_player) 

	if sound_on == true: 
		bgsound_player.play() 
	else: 
		bgsound_player.stop()


	openin_door = AudioStreamPlayer.new() 
	openin_door.stream = load("res://sound/openingdoor.mp3") 
	add_child(openin_door) 

	if open: 
		openin_door.play()


	closing_door = AudioStreamPlayer.new() 
	closing_door.stream = load("res://sound/closingdoor.mp3") 
	add_child(closing_door) 

	if closing: 
		closing_door.play()
