class_name RoundCount
extends Label


func _ready() -> void:
	text = "0"
	GameManager.GameEventBus.OnWaveStarted.connect(ChangeNum)


func ChangeNum(currentWave: int) -> void:
	text = str(currentWave)
