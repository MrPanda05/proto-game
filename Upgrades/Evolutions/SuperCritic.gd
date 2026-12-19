class_name SuperCritic
extends BaseUpgrade


func ApplyUpgradeStats(entity: Node2D) -> void:
	for child:Node in entity.get_children():
		var stats :PlayerStatsComponent = child as PlayerStatsComponent
		if stats == null: continue
		stats.SetSuperCritChance(1)

func AddComponent(entity: Node2D) -> void:
	pass
