class_name VampireEvolution
extends BaseUpgrade

@export var value: float = 0

func ApplyUpgradeStats(entity: Node2D) -> void:
	for child:Node in entity.get_children():
		var stats :PlayerStatsComponent = child as PlayerStatsComponent
		if stats == null: continue
		stats.SetLifeSteal(stats.lifeSteal + value)

func AddComponent(entity: Node2D) -> void:
	pass
