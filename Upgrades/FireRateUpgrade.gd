class_name AtkSpeedUpgrade
extends BaseUpgrade

@export var value: float

func AddComponent(entity: Node2D) -> void:
	pass

func ApplyUpgradeStats(entity: Node2D) -> void:
	for child: Node in entity.get_children():
		var stats : StatsComponent = child as StatsComponent
		if stats == null: continue
		stats.SetFireRatePercent(stats.fireRatePercent + value)
