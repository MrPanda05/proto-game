class_name VolumeSlider
extends MarginContainer

@export var audioBus: String
@export var audioTest: AudioStream
@onready var _audioLabel: Label = $Hbox/Label
@onready var _slideAudio: HSlider = $Hbox/HSlider
@export var focusOnVisible: bool = false

func _ready() -> void:
	if(GameManager.GameData != null):
		match(audioBus):
			"Master":
				_slideAudio.set_value_no_signal(GameManager.GameData.masterVolume)
				var idx :int = AudioServer.get_bus_index(audioBus)
				var linear : float = GameManager.GameData.masterVolume / 100.0
				AudioServer.set_bus_mute(idx, is_zero_approx(linear))
				AudioServer.set_bus_volume_db(idx, linear_to_db(linear))
			"SFX":
				_slideAudio.set_value_no_signal(GameManager.GameData.sfxVolume)
				var idx :int = AudioServer.get_bus_index(audioBus)
				var linear : float = GameManager.GameData.sfxVolume / 100.0
				AudioServer.set_bus_mute(idx, is_zero_approx(linear))
				AudioServer.set_bus_volume_db(idx, linear_to_db(linear))
			"Music":
				_slideAudio.set_value_no_signal(GameManager.GameData.musicVolume)
				var idx :int = AudioServer.get_bus_index(audioBus)
				var linear : float = GameManager.GameData.musicVolume / 100.0
				AudioServer.set_bus_mute(idx, is_zero_approx(linear))
				AudioServer.set_bus_volume_db(idx, linear_to_db(linear))
	_audioLabel.text = audioBus
	if(focusOnVisible):
		visibility_changed.connect(FocusMe)


func FocusMe() -> void:
	if is_visible_in_tree():
		_slideAudio.grab_focus.call_deferred()

func OnHSliderValueChanged(value: float) -> void:
	var idx :int = AudioServer.get_bus_index(audioBus)
	var linear : float = value / 100.0
	AudioServer.set_bus_mute(idx, is_zero_approx(linear))
	AudioServer.set_bus_volume_db(idx, linear_to_db(linear))
	match(audioBus):
		"Master":
			GameManager.GameData.masterVolume = value
		"SFX":
			GameManager.GameData.sfxVolume = value
		"Music":
			GameManager.GameData.musicVolume = value
	GameManager.SaveData()
