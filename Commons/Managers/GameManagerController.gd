class_name GameManagerController
extends Node

enum States { MENU, PLAYING, PAUSED, UPGRADE, EVOLVED, GAMEOVER }

signal OnStateChanged

@export var GameEventBus: GameplayBus
@export var CurrentState: States

@onready var UpgradeHolder: PlayerUpgrades = $PlayerUpgrades
@onready var PlayerMusic: MusicPlayer = $MusicPlayer
@onready var SFXPlayer: AudioPlayer = $AudioPlayer

var CurrentPlayer:PlayerRig

var totalCoins: int = 0

func FindPlayer() -> void:
	CurrentPlayer = get_tree().get_first_node_in_group("Player")

func ResetStates() -> void:
	totalCoins = 0
	CurrentPlayer = null

func PauseGame() -> void:
	ChangeState(States.PAUSED)

func UnPauseGame() -> void:
	ChangeState(States.PLAYING)

func _ready() -> void:
	GameEventBus.OnCoinPickUp.connect(HandleCoins)

func ChangeState(newState: States) -> void:
	CurrentState = newState
	OnStateChanged.emit()

func RaiseUpgradeEvent(upgradedPicked: BaseUpgrade) -> void:
	GameEventBus.OnUpgradePicked.emit(upgradedPicked)

func HandleCoins() -> void:
	totalCoins += 1
	GameEventBus.OnCoinUpdated.emit()

func ConsumeCoins(amount: int) -> void:
	totalCoins -= amount
	GameEventBus.OnCoinUpdated.emit()
