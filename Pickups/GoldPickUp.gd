class_name GoldPickUp
extends BasePickup


func OnPickUp() -> void:
	print("Pick up coin")
	GameManager.GameEventBus.OnCoinPickUp.emit()
	get_parent().queue_free()
