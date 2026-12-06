class_name CritChanceUpgrade
extends BaseUpgrade

@export var value: float = 5

func ApplyUpgradeStats(entity: Node2D):
	for child in entity.get_children():
		var stats := child as PlayerStatsComponent
		if stats == null: continue
		stats.SetCritChance(stats.critChance + value)

func AddComponent(entity: Node2D):
	pass
