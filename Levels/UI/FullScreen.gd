class_name FullScreen
extends MarginContainer

@onready var toggle: CheckButton = $HBoxContainer/OptionButton

func _ready() -> void:
	OnOptionButtonToggled(GameManager.GameData.isFullScreen)
	toggle.set_pressed_no_signal(GameManager.GameData.isFullScreen)

func OnOptionButtonToggled(toggled_on: bool) -> void:
	var mode : DisplayServer.WindowMode = DisplayServer.window_get_mode()
	var is_fullscreen : bool = mode == DisplayServer.WINDOW_MODE_FULLSCREEN or mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	if(toggled_on):
		if(!is_fullscreen):
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	GameManager.GameData.isFullScreen = toggled_on
	GameManager.SaveData()
