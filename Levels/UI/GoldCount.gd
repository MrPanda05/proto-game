class_name GoldCount
extends Label


func _ready() -> void:
	text = "0"
	GameManager.GameEventBus.OnCoinUpdated.connect(ChangeNum)


func ChangeNum() -> void:
	text = str(GameManager.totalCoins)
