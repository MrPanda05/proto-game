class_name EnablePanel
extends Button

@export var panel: Control

func OnButtonDown() -> void:
	panel.visible = true
