class_name  UpgradeCanvas
extends CanvasLayer


@onready var _waveManager: WaveManager = $"../WaveManager"
@onready var _rerollButton: RerollButton = $Panel/PanelContainer/HBoxContainer/RerollButton
var _allUpgrades: Array[UpgradeBox]
@export var _upgradeResource: Array[BaseUpgrade]
@export var _costToRerell: bool = true
@export var _showUpgradesfx: AudioStream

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
	GameManager.PlayerMusic.Pause()
	GameManager.SFXPlayer.Play(_showUpgradesfx)
	RollUpgrades()
	visible = true
	_allUpgrades[0].ForceFocus()

func RollUpgrades() -> void:
#	pegar upgrades disponíveis pelos Resources
	var indice: int = 0
	var tierRoll: int = 0
	var rarity: int = 0
	var availableUpgrades: Array[BaseUpgrade] = _upgradeResource
	var filteredUpgrades: Array[BaseUpgrade]
	var nextWave: int = _waveManager.currentWave
	var previousWave: int = nextWave-1
	for card: UpgradeBox in _allUpgrades:
		# Roll do tier
		tierRoll = RollCardTier()
		if(previousWave == 1 || previousWave % 5 == 0):
			rarity = 2
		else:
			if tierRoll < 85:
				rarity = 0
			elif tierRoll < 100:
				rarity = 1
		# Filtra as cartas pelo rarity
		filteredUpgrades = availableUpgrades.filter(func(n: BaseUpgrade) -> bool: return n.rarity == rarity)
		if filteredUpgrades.is_empty():
			filteredUpgrades = availableUpgrades.filter(func(n: BaseUpgrade) -> bool: return n.rarity < rarity)
		if filteredUpgrades.is_empty():
			filteredUpgrades = availableUpgrades
		# Roll da carta
		indice = randi_range(0, filteredUpgrades.size()-1)
		card.currentUpgrade = filteredUpgrades.pop_at(indice)
		card.updateUpgrade()
		# Remover tipo de upgrade do pool
		availableUpgrades = availableUpgrades.filter(func(n: BaseUpgrade) -> bool: return n.id != card.currentUpgrade.id)


func RollCardTier() -> int:
	return randi_range(1, 100)

func UpgradedPicked(upgrade: BaseUpgrade) -> void:
	GameManager.PlayerMusic.Resume()
	GameManager.RaiseUpgradeEvent(upgrade)
	GameManager.CurrentState = GameManager.States.PLAYING
	visible = false

func RedoUpgrade() -> void:
	if(!_costToRerell):
		RollUpgrades()
		return
	if(GameManager.totalCoins < 5): return
	RollUpgrades()
	GameManager.ConsumeCoins(5)

func FindUpgradeCards() -> void:
	if(_allUpgrades.size() != 0):
		for card:UpgradeBox in _allUpgrades:
			card.OnUpgradePicked.disconnect(UpgradedPicked)
	_allUpgrades.assign(find_children("*", "UpgradeBox", true, false))
	for card:UpgradeBox in _allUpgrades:
		card.OnUpgradePicked.connect(UpgradedPicked)
