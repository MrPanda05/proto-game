class_name PlayerUpgrades
extends Node


@export
var _stacks: Dictionary[StringName, int] = {}

@export
var Upgrades: Array[BaseUpgrade]

signal OnStacksChanged(upgrade: BaseUpgrade, stacks: int)

func _ready() -> void:
	GameManager.GameEventBus.OnUpgradePicked.connect(Add)

# PlayerUpgrades.gd
func Add(upgrade: BaseUpgrade) -> void:
	if(!Upgrades.has(upgrade)):
		Upgrades.append(upgrade)
	var stacks : int = GetStacks(upgrade.id) + upgrade.stackIncrease
	_stacks[upgrade.id] = stacks
	OnStacksChanged.emit(upgrade, stacks)
	if upgrade.evolution != null and stacks >= upgrade.evolveAtStacks:
		_Evolve(upgrade.evolution)

func _Evolve(evolved: BaseUpgrade) -> void:
	if Upgrades.has(evolved): return          
	Upgrades.append(evolved)  
	_stacks[evolved.id] = 1
	OnStacksChanged.emit(evolved, GetStacks(evolved.id))                
	var player : PlayerRig = get_tree().get_first_node_in_group("Player") as PlayerRig
	if player != null:
		evolved.ApplyUpgradeStats(player)
		evolved.AddComponent(player)
	GameManager.GameEventBus.OnUpgradeEveloutionGained.emit(evolved)

func GetStacks(id: StringName) -> int:
	return _stacks.get(id, 0)

func Clear() -> void:
	_stacks.clear()
	Upgrades.clear()
