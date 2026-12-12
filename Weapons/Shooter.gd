class_name Shooter
extends BaseWeapon


func Attack(dir: Vector2, maxPierce: int) -> void:
	if BulletScene == null:
		printerr("BulletScene is null, fix it!")
		return
	var bullet: BaseBullet = BulletScene.instantiate()
	get_tree().current_scene.add_child(bullet)   # see note below
	bullet.SetUp(_enemyMask, _currentDamageData)
	bullet.global_position = _bulletExitPoint.global_position
	bullet.Move(dir.normalized())
	bullet.maxHitCount = maxPierce


func MoveWeapon(targetPos: Vector2) -> void:
	if _weaponVisual == null: return
	_weaponVisual.global_rotation = (targetPos - global_position).angle() + PI / 2
