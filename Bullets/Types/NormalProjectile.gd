class_name NormalProjectile
extends BaseBullet

@export var _spin: bool
var _direction: Vector2
var _hitEffect: PackedScene = preload("res://VFX/shootHit.tscn")

func OnContact(hurt: HurtboxComponent) -> void:
	if(!CanDoDamage(hurt)): return
	var hasUpgrade: bool = false
	for i:BaseUpgrade in hitData.Upgrades:
		if(i.id == "14"):
			hasUpgrade = true
	if(IsProjectile(hurt)):
		_hitCount += 1
		if(_hitCount >= maxHitCount):
			SpriteShatter.Spawn(bulletVisual, Vector2.UP)
			queue_free()
		pass
	else:
		## Enemy will have nothing anyways
		for i:BaseUpgrade in hitData.Upgrades:
			if(i.WhoToApplyComponent == i.ApplyToWho.Enemy):
				i.AddComponent(hurt.get_parent())
		hurt.DoDamage(hitData)
		var hitEffect: ParticlePlayer = _hitEffect.instantiate() as ParticlePlayer
		get_tree().root.add_child(hitEffect)
		hitEffect.global_position = global_position
		hitEffect.initialize()
		if(!hasUpgrade):
			queue_free()

func Move(dir: Vector2) -> void:
	_direction = dir
	look_at(global_position - _direction)


func _physics_process(delta: float) -> void:
	if(GameManager.CurrentState == GameManager.States.PLAYING):
		velocity = _direction * speed
		if(_spin):
			bulletVisual.rotation_degrees += 270 * delta
		var collided: bool = move_and_slide()
		if(collided):
			var hitEffect: ParticlePlayer = _hitEffect.instantiate() as ParticlePlayer
			get_tree().root.add_child(hitEffect)
			hitEffect.global_position = global_position
			hitEffect.initialize()
			queue_free()


func OnTimerTimeout() -> void:
	queue_free()
