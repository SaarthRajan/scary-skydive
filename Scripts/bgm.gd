extends AudioStreamPlayer

# This is a global script that runs the BGM (See README for attribution). 

const MUSIC: AudioStream = preload("res://Music/bgm.mp3")

func _play_music(music: AudioStream, volume: float = 0.0) -> void:
	if stream == music:
		return
		
	stream = music
	volume_db = volume
	play()

func _ready() -> void:
	# lower sound for audability of the SFX
	_play_music(MUSIC, -20.0)
