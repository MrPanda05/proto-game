class_name MusicPlayer
extends Node

@export var currentMusic: AudioStreamPlayer

@export var mainMenuMusic: AudioStream
@export var gameplayMusic: AudioStream


func PlayMainMenuMusic() -> void:
	currentMusic.stream = mainMenuMusic
	currentMusic.play()

func PlayGamePlayuMusic() -> void:
	currentMusic.stream = gameplayMusic
	currentMusic.play()


func Pause() -> void:
	currentMusic.stream_paused = true

func Resume() -> void:
	currentMusic.stream_paused = false
