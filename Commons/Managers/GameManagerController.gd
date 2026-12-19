class_name GameManagerController
extends Node

enum States { MENU, PLAYING, PAUSED, UPGRADE, EVOLVED, GAMEOVER }

signal OnStateChanged

@export var GameEventBus: GameplayBus
@export var CurrentState: States

@onready var UpgradeHolder: PlayerUpgrades = $PlayerUpgrades
@onready var PlayerMusic: MusicPlayer = $MusicPlayer
@onready var SFXPlayer: AudioPlayer = $AudioPlayer
var GameData: ConfigData = null

var CurrentPlayer:PlayerRig

var totalCoins: int = 0

const SETTINGS_PATH : String = "user://settings.cfg"

func SaveData() -> bool:
	var file : FileAccess = FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if(file == null):
		push_error("Could not save: %s" % error_string(FileAccess.get_open_error()))
		return false
	file.store_string(JSON.stringify({
		"MasterVolume": GameData.masterVolume,
		"SfxVolume": GameData.sfxVolume,
		"MusicVolume": GameData.musicVolume,
		"FullScreen": GameData.isFullScreen,
		"Vsync": GameData.isVsync,
		"Resolution": GameData.resolution
	}))
	return true

func LoadData() -> bool:
	if(!FileAccess.file_exists(SETTINGS_PATH)):
		return false
	GameData = ConfigData.new()
	var file : FileAccess = FileAccess.open(SETTINGS_PATH, FileAccess.READ)
	if (file == null):
		return false
	var data : Dictionary = JSON.parse_string(file.get_as_text())
	if(not data is Dictionary):
		return false
	GameData.masterVolume = data.get("MasterVolume", GameData.masterVolume)
	GameData.sfxVolume = data.get("SfxVolume", GameData.sfxVolume)
	GameData.musicVolume = data.get("MusicVolume", GameData.musicVolume)
	GameData.isFullScreen = data.get("FullScreen", GameData.isFullScreen)
	GameData.isVsync = data.get("Vsync", GameData.isVsync)
	GameData.resolution = data.get("Resolution", GameData.resolution)
	return true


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
	var loaded: bool = LoadData()
	if(!loaded):
		GameData = ConfigData.new()
		SaveData()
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
