class_name FragmentationComponent
extends Node2D

var healthCompo:HealthComponent
var _myUpgrade: FragmentationUpdate
@export var projectile:PackedScene
@export var baseDamage: float
var _player:PlayerRig
var parent:BaseEnemyBody

func _ready() -> void:
	parent = get_parent() as BaseEnemyBody
	healthCompo = parent.get_node("HealthComponent")
	healthCompo.OnDeath.connect(OnDeath)
	_player = GameManager.CurrentPlayer

func OnDeath(hitData:HitInfo) -> void:
	var stacks: int = GameManager.UpgradeHolder.GetStacks(_myUpgrade.id)
	for i:int in range(stacks):
		var instance:NormalProjectile = projectile.instantiate()
		var damageData:HitInfo = _player.damageCalculator.CalculateDamage(_player.Stats, GameManager.UpgradeHolder.Upgrades, _player, null)
		damageData.damage *= 0.25
		damageData.damage = clampf(damageData.damage, 1, 9999999)
		instance.Move(Vector2(randf_range(-1,1), randf_range(-1,1)).normalized())
		instance.global_position = parent.global_position
		parent.get_parent().add_child(instance)
		instance.SetUp((1<<0)|(1<<1)|(1<<3), damageData)
		instance.scale = Vector2(0.25, 0.25)
