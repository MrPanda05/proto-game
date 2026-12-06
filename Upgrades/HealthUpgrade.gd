class_name HealthUpgrade
extends BaseUpgrade

@export var value: float

func AddComponent(entity: Node2D) -> void:
	pass

func ApplyUpgradeStats(entity: Node2D) -> void:
	var newValue: float = 0;
	var statsComp: StatsComponent
	var healthComp: HealthComponent
	for child:Node in entity.get_children():
		if is_instance_of(child, StatsComponent):
			statsComp = child
		if is_instance_of(child, HealthComponent):
				healthComp = child
	statsComp.SetMaxHealth(statsComp.maxHealth + value)
	healthComp.SetUp(statsComp.maxHealth, true)
