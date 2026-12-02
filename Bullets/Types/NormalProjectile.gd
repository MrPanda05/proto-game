class_name NormalProjectile
extends BaseBullet

var _direction: Vector2

func OnContact(hurt: HurtboxComponent):
	if(!CanDoDamage(hurt)): return
	if(IsProjectile(hurt)):
		#_hitCount += 1
		#if(_hitCount >= maxHitCount):
			#queue_free()
		pass
	else:
		for i in hitData.Upgrades:
			i.AddComponent(hurt.get_parent())
		hurt.DoDamage(hitData)
		queue_free()

func Move(dir: Vector2):
	_direction = dir



func _physics_process(delta: float) -> void:
	if(GameManager.CurrentState == GameManager.States.PLAYING):
		velocity = _direction * speed
		bulletVisual.rotation_degrees += 270 * delta
		var collided: bool = move_and_slide()
		if(collided):
			queue_free()


func OnTimerTimeout() -> void:
	queue_free()
