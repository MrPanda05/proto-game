class_name CrictDamageUpgrade
extends BaseUpgrade

@export var value: float = 5

func ApplyUpgradeStats(entity: Node2D):
	for child in entity.get_children():
		var stats := child as PlayerStatsComponent
		if stats == null: continue
		var stacks: int = GameManager.UpgradeHolder.GetStacks(id)
		stats.SetCritDamageMultiplier(2*stacks + 1)

func AddComponent(entity: Node2D):
	pass
