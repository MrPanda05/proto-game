class_name VolumeSlider
extends MarginContainer

@export var audioBus: String
@export var audioTest: AudioStream
@onready var _audioLabel: Label = $Hbox/Label
@onready var _slideAudio: HSlider = $Hbox/HSlider

func _ready() -> void:
	_audioLabel.text = audioBus


func OnHSliderValueChanged(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(audioBus), linear_to_db(value))
