class_name SpawnManager
extends Node2D


@onready var _waveManager: WaveManager = $".."

@export var _spawnPoint: Node2D

var _currentMaxEnemies: int = 0
var _currentEnemies: int = 0
var _lastRoundMaximumSpawned: int = 0

var target: PlayerRig

@export var EnemyData: Array[EnemyStats]

func _ready() -> void:
	target = get_tree().get_first_node_in_group("Player")
	GameManager.GameEventBus.OnWaveStarted.connect(Spawn)
	print(EnemyData.size(), " | ", EnemyData[0].resource_path, " | ", EnemyData[0].enemy_path)

func OnEnemyDeath(_hitData: HitInfo) -> void:
	_currentEnemies -= 1
	if(_currentEnemies <= 0):
		_waveManager.EndCurrentWave()
		_currentEnemies = 0;
		print("Wave ended")

## Check if can on current wave
func CanSpawn(stats: EnemyStats, currentWave: int) -> bool:
	## Can't spawn due to not being on the minimal wave
	if(currentWave < stats.minWave): return false
	## Can't spawn due to being above max wave, max wave -1 means can spawn forever
	if(stats.maxWave != -1 && currentWave > stats.maxWave): return false
	#add price here later
	return true

## Filter the list from highest price to lowest (not fully implemented yet)
func FilterToHighestToLowest(currentWave: int, price: int) -> Array[EnemyStats]:
	var filterList: Array[EnemyStats]
	for i:EnemyStats in EnemyData:
		if(i.price > price): continue
		if(CanSpawn(i, currentWave)):
			filterList.append(i)
	filterList.sort_custom(func(a: EnemyStats,b: EnemyStats) -> bool: return a.price > b.price)
	return filterList

## Calculate total wave cost
## On list of spawnableenemies, make sure its from priciest to chepaer
## If current selected enemy can spawn on current wave, check its price
## If can afford it, deduct its cost

func Spawn(currentWave: int) -> void:
	var price: int = ceili(pow(currentWave, 1.2) * 1.6 + 10) + randi_range(0, randi_range(1,10))
	var possibleEnemies: Array[EnemyStats] = FilterToHighestToLowest(currentWave, price)
	if possibleEnemies.is_empty():
		printerr("Possible list of enemies is Zero, check max, min waves and prices")
		return
	if currentWave < 52:
		_currentMaxEnemies = ceili(6.8 * pow(1.05, currentWave))
		
	else:
		_currentMaxEnemies = floori(1.7 * currentWave)
	_currentMaxEnemies = maxi(3, _currentMaxEnemies + randi_range(-1, 5))
	if(_currentEnemies < _lastRoundMaximumSpawned):
		_currentEnemies = _lastRoundMaximumSpawned
	var maxSpawnCount: Array[int] = []
	var tempArr: Array[int] = []
	for e:EnemyStats in possibleEnemies:
		maxSpawnCount.append(maxi(1, ceili(float(price) / e.price)) + randi_range(0, randi_range(1,3)))
		tempArr.append(0)
	_lastRoundMaximumSpawned = _currentEnemies
	print("Current wave price: ", price, " | max allowed enemies: ", _currentMaxEnemies, " | Enemies quantitis", maxSpawnCount)
	while _currentEnemies < _currentMaxEnemies:
		var spawnedThisPass : bool= false
		for i: int in range(possibleEnemies.size()):
			if _currentEnemies >= _currentMaxEnemies: break
			if tempArr[i] >= maxSpawnCount[i]: continue
			_SpawnEnemy(possibleEnemies[i], currentWave)
			tempArr[i] += 1
			spawnedThisPass = true
		if not spawnedThisPass:
			break  # every cap reached, avoid infinite loop

func _SpawnEnemy(stats: EnemyStats, currentWave: int) -> void:
	var scene : PackedScene = load(stats.enemy_path) as PackedScene
	var instance: BaseEnemyBody = scene.instantiate()
	instance.target = target
	_waveManager.get_parent().add_child(instance)
	instance.global_position = _spawnPoint.global_position + Vector2(randf_range(-400, 400), randf_range(-50, 50))
	instance.connect("OnDeath", OnEnemyDeath)
	instance.SetUpEnemy(currentWave-1)
	_currentEnemies += 1
