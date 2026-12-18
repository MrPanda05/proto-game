class_name ExitPanelButton
extends Button

@export var panel: Control

func _ready() -> void:
	panel.visible = false

func OnButtonDown() -> void:
	panel.visible = false


func OnVisibilityChanged() -> void:
	if(visible):
		grab_focus()
