class_name VsycToggle
extends MarginContainer


func OnOptionButtonToggled(toggled_on: bool) -> void:
	var mode := DisplayServer.VSYNC_ENABLED if toggled_on else DisplayServer.VSYNC_DISABLED
	DisplayServer.window_set_vsync_mode(mode)
