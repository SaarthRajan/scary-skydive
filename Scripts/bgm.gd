extends AudioStreamPlayer

const MUSIC: AudioStream = preload("res://Music/bgm.mp3")


func _play_music(music: AudioStream, volume: float = 0.0) -> void:
	if stream == music:
		return
		
	stream = music
	volume_db = volume
	play()

func _ready() -> void:
	_play_music(MUSIC, -20.0)
