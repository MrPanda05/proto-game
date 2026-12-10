class_name HoverStateRIG
extends EnemyState

## Add variation between enemies
var _personalOffset: Vector2 = Vector2.ZERO
@export var inverted: bool = false
@export var hasRandomOffset: bool = false
@export var chaseTarget: bool = false

var deadzone: float = 0
@export var leashFollow: bool = true

var _anchorX: float = 0.0
var _deadzone: float = 0.0

func Enter() -> void:
	if(hasRandomOffset):
		_personalOffset = Vector2(
			randf_range(-enemy.Data.spreadX, enemy.Data.spreadX) * randf_range(1.0, 3.5),
			randf_range(-enemy.Data.spreadY, enemy.Data.spreadY) * randf_range(1.0, 3.5)
		)
	else:
		_personalOffset = Vector2.ZERO
	_deadzone = randf_range(-90, 90)
	_anchorX = enemy.global_position.x - _personalOffset.x

func FixUpdate(delta: float) -> void:
	if (!is_instance_valid(enemy.target)):
		enemy.desiredVelocity = Vector2.ZERO
		return
	var targetX: float = enemy.target.global_position.x
	if (inverted):
		targetX = 1920.0 - targetX
	UpdateAnchorX(targetX)
	var anchor: Vector2
	if chaseTarget:
		anchor = Vector2(_anchorX, enemy.target.global_position.y) + _personalOffset
	else:
		anchor = Vector2(_anchorX, enemy.Data.desiredHeight) + _personalOffset
	SteerTo(anchor, delta)

func UpdateAnchorX(targetX: float) -> void:
	var diff: float = targetX - _anchorX
	if (absf(diff) <= _deadzone):
		return
	if leashFollow:
		_anchorX = targetX - signf(diff) * _deadzone
	else:
		_anchorX = targetX
