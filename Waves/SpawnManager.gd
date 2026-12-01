class_name SpawnManager
extends Node2D


@onready var _waveManager: WaveManager = $".."

@export var _spawnPoint: Node2D

var _currentMaxEnemies: int = 0
var _currentEnemies: int = 0

var target: PlayerRig

@export var EnemyData: Array[EnemyStats]

func _ready() -> void:
	target = get_tree().get_first_node_in_group("Player")
	GameManager.GameEventBus.OnWaveStarted.connect(Spawn)
	print(EnemyData.size(), " | ", EnemyData[0].resource_path, " | ", EnemyData[0].enemy_path)

func OnEnemyDeath():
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
	for i in EnemyData:
		if(i.price > price): continue
		if(CanSpawn(i, currentWave)):
			filterList.append(i)
	filterList.sort_custom(func(a,b): return a.price > b.price)
	return filterList

## Calculate total wave cost
## On list of spawnableenemies, make sure its from priciest to chepaer
## If current selected enemy can spawn on current wave, check its price
## If can afford it, deduct its cost

func Spawn(currentWave: int):
	var price:int = 100
	var possibleEnemies: Array[EnemyStats] = FilterToHighestToLowest(currentWave, price)
	if(possibleEnemies.size() <= 0):
		printerr("Possible list of enemies is Zero, check max, min waves and prices")
	## Caps the enemy spawn
	if(currentWave < 60):
		_currentMaxEnemies = ceili(5*pow(1.05, currentWave))
	else:
		_currentMaxEnemies = floori(1.6*currentWave + 1)
	_currentMaxEnemies += randi_range(-3, 3)
	print("Current wave: ", currentWave, " | Max enemies: ", _currentMaxEnemies)
	var maxSpawnCount: Array[int]
	## Spawn idea, price is the budged is possible enemy can spend, so enemy with cost 25 and 5
	## you can spawn 4 of the 25, and 20 of the 5
	for i in possibleEnemies:
		print("price: ", price, " | current enemy price:", i.price)
		maxSpawnCount.append(ceili(price/i.price))
	print(maxSpawnCount)
	## Has the possible enemies array and the spawcount array
	## Loops until max enemy is reached, basicly
	## it looks at the possible enemies and at the maximium spawn count
	## if has reached max skip, else spawn and increase it.
	var tempArr: Array[int]
	for j in range(maxSpawnCount.size()):
		tempArr.append(0)
	while(_currentEnemies < _currentMaxEnemies):
		for i in range(possibleEnemies.size()):
			var max = maxSpawnCount[i]
			var currentCount = tempArr[i]
			if(currentCount < max):
				var scene: PackedScene = load(possibleEnemies[i].enemy_path) as PackedScene
				var instance:BaseEnemyBody = scene.instantiate()
				instance.target = target
				instance.freeze = true
				instance.global_position = position
				instance.freeze = false
				_waveManager.get_parent().add_child(instance)
				_currentEnemies += 1
				instance.global_position = _spawnPoint.global_position + Vector2(randf_range(-400, 400), 0.0)
				instance.connect("OnDeath", OnEnemyDeath)
				instance._healthComponent.SetUp(instance._healthComponent.maxHealth * _waveManager.currentWave, true)
				tempArr[i] += 1
	possibleEnemies.clear()
	maxSpawnCount.clear()
	tempArr.clear()
