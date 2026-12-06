class_name  UpgradeCanvas
extends CanvasLayer


@onready var _waveManager: WaveManager = $"../WaveManager"
@onready var _rerollButton: RerollButton = $Panel/PanelContainer/HBoxContainer/RerollButton
var _allUpgrades: Array[UpgradeBox]
@export var _upgradeResource: Array[BaseUpgrade]

func _ready() -> void:
	if(_waveManager == null): return
	visible = false
	GameManager.GameEventBus.OnWaveEnded.connect(ShowUpgrades)
	_rerollButton.OnRerollClicked.connect(RedoUpgrade)
	const path: String = "res://Upgrades/UpgradeResources/"
	for file_name:String in ResourceLoader.list_directory(path):
		_upgradeResource.append(load(path.path_join(file_name)))
	FindUpgradeCards()

func ShowUpgrades() -> void:
	RollUpgrades()
	visible = true

func RollUpgrades() -> void:
#	pegar upgrades disponíveis pelos Resources
	var indice: int = 0
	for card: UpgradeBox in _allUpgrades:
		indice = randi_range(0, _upgradeResource.size()-1)
		card.currentUpgrade = _upgradeResource[indice]
		card.updateUpgrade()

func UpgradedPicked(upgrade: BaseUpgrade) -> void:
	GameManager.RaiseUpgradeEvent(upgrade)
	GameManager.CurrentState = GameManager.States.PLAYING
	visible = false

func RedoUpgrade() -> void:
	print("Get other upgrades")
	RollUpgrades()
	pass

func FindUpgradeCards() -> void:
	if(_allUpgrades.size() != 0):
		for card:UpgradeBox in _allUpgrades:
			card.OnUpgradePicked.disconnect(UpgradedPicked)
	_allUpgrades.assign(find_children("*", "UpgradeBox", true, false))
	for card:UpgradeBox in _allUpgrades:
		card.OnUpgradePicked.connect(UpgradedPicked)
