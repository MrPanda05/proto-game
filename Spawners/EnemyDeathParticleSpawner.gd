class_name EnemyDeathParticleSpawner
extends Node


@export var enemyDeathEvent: EnemyDeathChannel
@export var goreParticle: PackedScene

func _ready() -> void:
	enemyDeathEvent.OnEnemyDeath.connect(SpawnGore)


func SpawnGore(globalPos: Vector2) -> void:
	var instance: ParticlePlayer = goreParticle.instantiate()  as ParticlePlayer
	instance.global_position = globalPos
	add_child(instance)
