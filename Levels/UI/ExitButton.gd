class_name ExitButton
extends Button


func _ready() -> void:
	if OS.has_feature("web"):
		visible = false


func OnButtonDown() -> void:
	get_tree().quit()
