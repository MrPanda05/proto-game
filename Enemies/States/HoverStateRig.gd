class_name HoverStateRIG
extends EnemyState

## Add variation between enemies
var _personalOffset: Vector2 = Vector2.ZERO
@export var inverted: bool = false
@export var hasRandomOffset: bool = false
@export var chaseTarget: bool = false

func Enter() -> void:
	if(hasRandomOffset):
		_personalOffset = Vector2(
			## Fix this so that it has both horizontal and vertical spreed
			randf_range(-enemy.Data.spreadX * randf_range(1, 3.5), enemy.Data.spreadX) * randf_range(1, 3.5),
			randf_range(-enemy.Data.spreadY * randf_range(1, 3.5), enemy.Data.spreadY * randf_range(1, 3.5))
		)
	else:
		_personalOffset = Vector2.ZERO

func FixUpdate(delta: float) -> void:
	if not is_instance_valid(enemy.target):
		enemy.desiredVelocity = Vector2.ZERO
		return
	var targetX: float = enemy.target.global_position.x
	if inverted:
		## Mirror around the arena center: center - (target - center)
		targetX = 1920 - targetX
	var anchor: Vector2 = Vector2.ZERO
	if(chaseTarget):
		anchor = Vector2(targetX, enemy.target.global_position.y) + _personalOffset
	else:
		anchor = Vector2(targetX, enemy.Data.desiredHeight) + _personalOffset
	SteerTo(anchor, delta)
