class_name PlayButton
extends Button

func _ready() -> void:
	grab_focus()

func OnButtonDown() -> void:
	print(get_tree().root.name)
	get_tree().change_scene_to_file("res://Levels/MainLevel.tscn")
	GameManager.CurrentState = GameManager.States.PLAYING
