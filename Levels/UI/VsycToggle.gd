class_name VsycToggle
extends MarginContainer

@onready var toggle: CheckButton = $HBoxContainer/OptionButton

func _ready() -> void:
	OnOptionButtonToggled(GameManager.GameData.isVsync)
	toggle.set_pressed_no_signal(GameManager.GameData.isVsync)

func OnOptionButtonToggled(toggled_on: bool) -> void:
	var mode : DisplayServer.VSyncMode = DisplayServer.VSYNC_ENABLED if toggled_on else DisplayServer.VSYNC_DISABLED
	DisplayServer.window_set_vsync_mode(mode)
	GameManager.GameData.isVsync = toggled_on
	GameManager.SaveData()
