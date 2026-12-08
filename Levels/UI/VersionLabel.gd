class_name VersionLabel
extends Label


func _ready() -> void:
	var project_version: String = ProjectSettings.get_setting("application/config/version")
	text = project_version
