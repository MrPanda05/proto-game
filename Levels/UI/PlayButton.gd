class_name PlayButton
extends Button


func OnButtonDown() -> void:
	print(get_tree().root.name)
	get_tree().change_scene_to_file("res://Levels/TestLevel.tscn")
	GameManager.CurrentState = GameManager.States.PLAYING
