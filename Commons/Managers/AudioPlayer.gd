class_name AudioPlayer
extends Node

@export var audioPlayer: AudioStreamPlayer

var _playback: AudioStreamPlaybackPolyphonic

func _ready() -> void:
	var poly : AudioStreamPolyphonic = AudioStreamPolyphonic.new()
	poly.polyphony = 16
	audioPlayer.stream = poly
	audioPlayer.play()
	_playback = audioPlayer.get_stream_playback() as AudioStreamPlaybackPolyphonic

func Play(sound: AudioStream, volume : float= 0.0, pitch : float= 1.0) -> void:
	if(sound == null): return
	_playback.play_stream(sound, 0.0, volume, pitch)
