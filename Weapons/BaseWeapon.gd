@abstract
class_name BaseWeapon
extends Node2D

@export var _weaponVisual: Sprite2D
@export var _bulletExitPoint: Node2D
@export var BulletScene: PackedScene
@export var shootSfx: AudioStream

var _cooldown: float = 0.0          # seconds between attacks
var _nextAttackMsec: int = 0
var _currentDamageData: HitInfo
var _enemyMask: int


@abstract func Attack(dir: Vector2, maxPierce:int) -> void
@abstract func MoveWeapon(targetPos: Vector2)-> void


func SetUpWeapon(cooldown: float, damageData: HitInfo, mask: int) -> void:
	_cooldown = cooldown
	_currentDamageData = damageData
	_enemyMask = mask


func CanAttack() -> bool:
	return Time.get_ticks_msec() >= _nextAttackMsec


# Player uses this; enemies call Attack() directly and manage timing themselves.
func TryAttack(dir: Vector2, maxPierce: int = 1) -> bool:
	if !CanAttack():
		return false
	Attack(dir, maxPierce)
	_nextAttackMsec = Time.get_ticks_msec() + int(_cooldown * 1000.0)
	return true


func ChangeBullet(bulletScene: PackedScene) -> void:
	BulletScene = bulletScene
