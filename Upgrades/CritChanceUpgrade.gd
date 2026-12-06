class_name CritChanceUpgrade
extends BaseUpgrade

@export var value: float = 5

func ApplyUpgradeStats(entity: Node2D) -> void:
	for child:Node in entity.get_children():
		var stats :PlayerStatsComponent = child as PlayerStatsComponent
		if stats == null: continue
		stats.SetCritChance(stats.critChance + value)

func AddComponent(entity: Node2D) -> void:
	pass
