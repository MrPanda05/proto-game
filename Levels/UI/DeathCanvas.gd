class_name DeathCanvas
extends CanvasLayer


func _ready() -> void:
	visible = false
	GameManager.OnStateChanged.connect(CheckGlobalState)

func CheckGlobalState() -> void:
	if(GameManager.CurrentState == GameManager.States.GAMEOVER):
		visible = true
func OnRetryButtonButtonDown() -> void:
	GameManager.CurrentState = GameManager.States.PLAYING
	GameManager.UpgradeHolder.Clear()
	get_tree().reload_current_scene()


func OnQuitButtonButtonDown() -> void:
	GameManager.UpgradeHolder.Clear()
	get_tree().change_scene_to_file("res://Levels/MainMenu.tscn")
