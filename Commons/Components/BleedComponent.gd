class_name BleedComponent
extends Node

var hurtBox:HurtboxComponent
var healthCompo:HealthComponent
@export var bleedDamage: float
var _canDoDamage: bool = false
@onready var TickTimer: Timer = $TickTime
@onready var StopTicking: Timer = $StopTicking
@export var damageEvent: EnemyDamageTaken
var _player:PlayerRig
var _myUpgrade: BleedUpgrade

func _ready() -> void:
	var parent:Node = get_parent()
	hurtBox = parent.get_node("HurtboxComponent")
	healthCompo = parent.get_node("HealthComponent")
	hurtBox.OnHit.connect(GotHit)
	_player = GameManager.CurrentPlayer

func GotHit(hit:HitInfo) -> void:
	_canDoDamage = true
	StopTicking.start()
	# The tick chain stops when bleeding expires, so restart it on a new hit
	if TickTimer.is_stopped():
		TickTimer.start()

func OnTimerTimeout() -> void:
	if(!_canDoDamage || GameManager.CurrentState == GameManager.States.PAUSED || GameManager.CurrentState == GameManager.States.UPGRADE): return
	var stacks : int = GameManager.UpgradeHolder.GetStacks(_myUpgrade.id)
	var evolved : int = _myUpgrade.evolution != null and GameManager.UpgradeHolder.GetStacks(_myUpgrade.evolution.id) > 0
	var bleedTotalDamage: float = bleedDamage * GameManager.UpgradeHolder.GetStacks(_myUpgrade.id)
	if(evolved):
		bleedTotalDamage *= 2
	healthCompo.TakeDamage(bleedTotalDamage)
	var data: HitInfo = _player.damageCalculator.CalculateDamage(_player.Stats, GameManager.UpgradeHolder.Upgrades, _player, null)
	data.damage = bleedTotalDamage
	damageEvent.OnHit.emit(data, hurtBox.global_position)
	TickTimer.start()


func OnStopTickingTimeout() -> void:
	_canDoDamage = false
