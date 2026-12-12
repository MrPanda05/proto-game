class_name EnemyDeathParticleSpawner
extends Node


@export var enemyDeathEvent: EnemyDeathChannel
@export var goldPickUp: PackedScene
@export var goreParticle: PackedScene

func _ready() -> void:
	enemyDeathEvent.OnEnemyDeath.connect(SpawnGore)


func SpawnGore(globalPos: Vector2) -> void:
	var instance: ParticlePlayer = goreParticle.instantiate()  as ParticlePlayer
	var dice: int = randi_range(1,100)
	if(dice < 30):
		var goldInstance: RigidBody2D = goldPickUp.instantiate()
		goldInstance.global_position = globalPos
		add_child(goldInstance)
	instance.global_position = globalPos
	add_child(instance)
