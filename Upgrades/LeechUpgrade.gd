class_name LeechUpgrade
extends BaseUpgrade

@export var value: float

func AddComponent(entity: Node2D) -> void:
	pass

func ApplyUpgradeStats(entity: Node2D) -> void:
	for child:Node in entity.get_children():
		var stats: PlayerStatsComponent = child as PlayerStatsComponent
		if stats == null: continue
		stats.SetLifeSteal(stats.lifeSteal + value)
