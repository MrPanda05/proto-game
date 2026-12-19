class_name CrictDamageUpgrade
extends BaseUpgrade

@export var value: float = 5

func ApplyUpgradeStats(entity: Node2D) -> void:
	for child:Node in entity.get_children():
		var stats :PlayerStatsComponent = child as PlayerStatsComponent
		if stats == null: continue
		var stacks: int = GameManager.UpgradeHolder.GetStacks(id)
		stats.SetCritDamageMultiplier(stats.critDamageMultiplier * value)

func AddComponent(entity: Node2D) -> void:
	pass
