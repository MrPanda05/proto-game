class_name GoldPickUp
extends BasePickup

@export var pickUPFx: AudioStream

func OnPickUp() -> void:
	print("Pick up coin")
	GameManager.SFXPlayer.Play(pickUPFx)
	GameManager.GameEventBus.OnCoinPickUp.emit()
	get_parent().queue_free()
