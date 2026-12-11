class_name UpgradeContainer
extends GridContainer

var _upgradeList: Array[BaseUpgrade]
@export var UpgradeCountScene: PackedScene

func _ready() -> void:
	GameManager.UpgradeHolder.OnStacksChanged.connect(UpdateList)

func UpdateList(upgrade: BaseUpgrade, stacks: int) -> void:
	if(_upgradeList.has(upgrade)):
		return
	for i: BaseUpgrade in _upgradeList:
		if(i.id == upgrade.id):
			return
	var instance: UpgradeCount = UpgradeCountScene.instantiate() as UpgradeCount
	add_child(instance)
	instance.SetUp(upgrade.icon, stacks, upgrade)
	_upgradeList.append(upgrade)
