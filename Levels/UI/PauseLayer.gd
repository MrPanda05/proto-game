class_name PauseLayer
extends CanvasLayer

@onready var settings: Panel = $Settings

func _ready() -> void:
	settings.visible = false

func Enable() -> void:
	GameManager.PauseGame()
	settings.visible = true

func Disable() -> void:
	GameManager.UnPauseGame()
	settings.visible = false
