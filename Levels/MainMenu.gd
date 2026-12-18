class_name MainMenu
extends Node2D

@onready var _credits: Panel = $UI/Credits
@onready var _settings: Panel = $UI/Settings
@onready var _playButton: Button = $UI/Panel/VBoxContainer/Main/HBoxContainer/Panel/HBoxContainer/PlayButton

## add save system, add missing upgrades, fix upgrades typing
func _ready() -> void:
	GameManager.PlayerMusic.PlayMainMenuMusic()
	_credits.hidden.connect(HandleVisibility)
	_settings.hidden.connect(HandleVisibility)


func HandleVisibility() -> void:
	_playButton.grab_focus.call_deferred()
