class_name SpawnManager
extends Node2D


@onready var _waveManager: WaveManager = $".."

@export var _testEnemy: PackedScene

@export var _spawnPoint: Node2D

var _currentMaxEnemies: int = 0
var _currentEnemies: int = 0

var target: PlayerRig

@export var EnemyData: Array[EnemyStats]

func _ready() -> void:
	target = get_tree().get_first_node_in_group("Player")
	GameManager.GameEventBus.OnWaveStarted.connect(Spawn)

func OnEnemyDeath():
	_currentEnemies -= 1
	if(_currentEnemies <= 0):
		_waveManager.EndCurrentWave()
		_currentEnemies = 0;
		print("Wave ended")

## Calculate total wave cost
## On list of spawnableenemies, make sure its from priciest to chepaer
## If current selected enemy can spawn on current wave, check its price
## If can afford it, deduct its cost

func Spawn(currentWave: int):
	print("Spawning enemies")
	_currentMaxEnemies = currentWave + 3
	for i in range(_currentMaxEnemies):
		var instance:BaseEnemyBody = _testEnemy.instantiate()
		instance.target = target
		instance.freeze = true
		instance.global_position = position
		instance.freeze = false
		_waveManager.get_parent().add_child(instance)
		_currentEnemies += 1
		instance.global_position = _spawnPoint.global_position + Vector2(randf_range(-400, 400), 0.0)
		instance.connect("OnDeath", OnEnemyDeath)
		instance._healthComponent.SetUp(instance._healthComponent.maxHealth * _waveManager.currentWave, true)
