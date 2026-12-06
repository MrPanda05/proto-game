class_name DamagePopOffSpawner
extends Node

@export var enemyChannel: EnemyDamageTaken
@export var damageScene: PackedScene

func _ready() -> void:
	enemyChannel.OnHit.connect(SpawnPopOff)

func SpawnPopOff(hitData: HitInfo, globalPos: Vector2) -> void:
	var instance: NumberDamagePopOff = damageScene.instantiate() as NumberDamagePopOff
	add_child(instance)
	instance.global_position = globalPos
	instance.ShowDamage(hitData)
