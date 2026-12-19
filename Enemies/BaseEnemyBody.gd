class_name BaseEnemyBody
extends RigidBody2D

@export var Data: EnemyStatsComponents
@export var target: Node2D


var desiredVelocity: Vector2 = Vector2.ZERO
var desiredGlobalPos: Vector2 = Vector2.ZERO
var Brain: FSM
var _angle: float = 0.0
var _canAttack: bool = false
@onready var _hurtBox: HurtboxComponent = $HurtboxComponent
@onready var _hitBox: HitboxComponent = $HitboxComponent
@onready var _healthComponent: HealthComponent = $HealthComponent
@onready var _visual: Sprite2D = $VisualHelper/Sprite2D
@onready var _anim: AnimationPlayer = $AnimationPlayer
var _wand: BaseWeapon
@export var enemyDamageEvent: EnemyDamageTaken
@export var enemyDeathEvent: EnemyDeathChannel

@export var _healingScaling : ScalingFactor
@export var _damageScaling : ScalingFactor
@export var _contactScaling : ScalingFactor
@export var deathFX: AudioStream
@export var hurtFX: AudioStream
var _isPaused: bool
signal OnDeath(hitData: HitInfo)


## HealthChanged
func OnHealthChanged() -> void:
	var fade : float= clampf(
		float(_healthComponent.currentHealth) / _healthComponent.maxHealth,
		0.35,
		1.0
	)
	_visual.modulate.a = fade

## On enemy death
func OnDied(hitData: HitInfo) -> void:
	OnDeath.emit(hitData)
	GameManager.SFXPlayer.Play(deathFX, 0, randf_range(0.9, 1.1))
	enemyDeathEvent.OnEnemyDeath.emit(global_position)
	SpriteShatter.Spawn(_visual, Vector2.UP, _visual.self_modulate)
	queue_free()

func OnDamageTaken(hitData: HitInfo) -> void:
	if(Brain.current_state.name == "OffScreenState" || _isPaused):
		return
	GameManager.SFXPlayer.Play(hurtFX, 0, randf_range(0.9, 1.1))
	_anim.play("OnHit")
	enemyDamageEvent.OnHit.emit(hitData, global_position)
	_healthComponent.TakeDamage(hitData.damage, hitData)
	if is_instance_of(hitData.Source, PlayerRig):
		hitData.Source.HandleLifeSteal(hitData)


func _ready() -> void:
	gravity_scale = 0.0
	lock_rotation = true
	can_sleep = false
	linear_damp = 4.0
	_angle = rotation
	if (Data == null):
		printerr("No data found")
	Brain = get_node_or_null("Brain")
	if (Brain == null):
		printerr("NO BRAIN")
	#Create something that will generate the correct hitinfo
	
	_visual.texture = Data.sprite
	_wand = get_node_or_null("Shooter")
	GameManager.OnStateChanged.connect(CheckGlobalState)
	CheckGlobalState()
	await AfterAttack()

func CheckGlobalState() -> void:
	_isPaused = GameManager.CurrentState != GameManager.States.PLAYING


func _physics_process(_delta: float) -> void:
	if(_isPaused): return
	queue_redraw()
	apply_central_force((desiredVelocity - linear_velocity) * Data.steerStrength * mass)
	if(_wand != null && _canAttack):
		_wand.Attack(target.global_position - global_position, 1)
		_anim.play("OnHit")
		await AfterAttack()


func AfterAttack() -> void:
	_canAttack = false
	var fire : float = Data.fireRate / Data.fireRatePercent
	await get_tree().create_timer(randf_range(fire, fire + 1.5)).timeout
	_canAttack = true

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if(_isPaused): 
		state.linear_velocity = Vector2.ZERO
		return
	if (target != null):
		var wanted : float= (target.global_position - state.transform.origin).angle() + PI / 2
		_angle = lerp_angle(_angle, wanted, clampf(Data.turnSpeed * state.step, 0.0, 1.0))
	state.transform = Transform2D(_angle, state.transform.origin)

func OnContactDamage(playerHurtBox:HurtboxComponent) ->void:
	var dataDamage: HitInfo = HitInfo.new()
	dataDamage.Source = self
	dataDamage.Attacker = self
	dataDamage.damage = Data.contactDamage
	playerHurtBox.DoDamage(dataDamage)

func OnStart() -> void:
	if (Brain != null):
		Brain.StartFSM()
	_hurtBox.OnHit.connect(OnDamageTaken)
	_healthComponent.OnHealthChanged.connect(OnHealthChanged)
	_healthComponent.OnDeath.connect(OnDied)
	_hitBox.OnAttackHit.connect(OnContactDamage)

## Sets up the enemy
func SetUpEnemy(_currentWave: int) -> void:
	var damageData: HitInfo = HitInfo.new()
	damageData.Source = self
	var base: BaseStats = Data.referenceStats
	if (base != null):
		Data.SetDamage(_damageScaling.GetScalingFactor(_currentWave, base.damage))
		Data.SetContactDamage(_contactScaling.GetScalingFactor(_currentWave, base.contactDamage))
		Data.SetMaxHealth(_healingScaling.GetScalingFactor(_currentWave, base.maxHealth))
	damageData.damage = Data.damage
	_healthComponent.SetUp(Data.maxHealth, true)
	if(_wand != null):
		_wand.SetUpWeapon(Data.fireRate/Data.fireRatePercent, damageData, (1<<0)|(1<<2)|(1<<3))
	SetUpColor(_currentWave + 1) 

func SetUpColor(_currentWave: int) -> void:
	var ref: EnemyStats = Data.referenceStats as EnemyStats
	var minWave: int = ref.minWave
	# How manny 5 have passed
	var everyTenth: int = (_currentWave - minWave)/5
	match (everyTenth):
		0:
			_visual.self_modulate = Color.WHITE
		1:
			_visual.self_modulate = Color.AQUAMARINE
		2:
			_visual.self_modulate = Color.AQUA
		3:
			_visual.self_modulate = Color.GREEN
		4:
			_visual.self_modulate = Color.ORANGE
		5:
			_visual.self_modulate = Color.RED
		_:
			_visual.self_modulate = Color(randf(), randf(), randf())
	
	
