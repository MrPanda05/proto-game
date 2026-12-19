class_name PlayerRig
extends RigidBody2D

enum States { PAUSED, PLAYING, DEAD }

@export var playerStates: States
@onready var Wand: BaseWeapon = $Shooter
@onready var Stats: PlayerStatsComponent = $PlayerStatsComponent
@onready var HealthComp: HealthComponent = $HealthComponent
@onready var DefenseComp: DefenseComponent = $DefenseComponent
@onready var hurtbox: HurtboxComponent = $HurtboxComponent
@onready var damageCalculator: DamageCalculator= $DamageCalculator

@onready var _playWalkAnim: AnimationPlayer = $PlayerWalkAnim
@onready var _playHurtAnim: AnimationPlayer = $PlayerHurtAnim
@export var _hurtsfx: AudioStream
@export var _pauseScreen: PauseLayer

@export var aimDistance: float = 200.0

var _jumpVel: float = 0
var _jumpGravity: float = 0
var _fallGravity: float = 0
var _variableJumpGravity: float = 0
var _horizontalInput: float = 0
var _jumpInput: bool = false
var _holdJumpInput: bool = false
var _hasJumped: bool = false
var _jumpCount: int = 0
var _isOnFloor: bool = false
var _isOnOneWay: bool = false
var _hasPressedDown: bool = false
var _autoShoot: bool = false
var _shootInput: bool = false
var _pauseInput: bool = false
var _lastWarpPos: Vector2 = Vector2(1920/2, 1080/2)

const ONE_WAY_LAYER : int = 6
const FLOOR_DOT : float = 0.7   # how upward a contact normal must be to count as floor

signal OnDeath
signal OnHit(hitdata: HitInfo)


func _ready() -> void:
	HealthComp.SetUp(Stats.maxHealth, true)
	RecomputeJump()
	gravity_scale = 0.0                       # we apply our own gravity
	lock_rotation = true                      # player must not tumble
	can_sleep = false
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_damp = 0.0                         # no drag, we control velocity directly
	contact_monitor = true                    # needed to read contacts (floor detection)
	max_contacts_reported = 8
	Stats.onChanged.connect(RecomputeJump)
	GameManager.GameEventBus.OnWaveEnded.connect(PausePlayer)
	GameManager.GameEventBus.OnUpgradePicked.connect(ReturnPlayer)
	GameManager.OnStateChanged.connect(CheckGlobalState)
	HealthComp.OnDeath.connect(PlayerDeath)
	hurtbox.OnHit.connect(OnDamageTaken)

func CheckGlobalState() -> void:
	if GameManager.CurrentState == GameManager.States.PLAYING:
		playerStates = States.PLAYING
	elif playerStates != States.DEAD && GameManager.CurrentState != GameManager.States.GAMEOVER:
		playerStates = States.PAUSED

func OnDamageTaken(hitdata: HitInfo) -> void:
	#HealthComp.TakeDamage(hitdata.damage)
	HealthComp.TakeDamage(DefenseComp.DamageReduction(Stats.defense, hitdata.damage))
	GameManager.SFXPlayer.Play(_hurtsfx, 0, randf_range(0.9, 1.1))
	OnHit.emit(hitdata)
	_playHurtAnim.stop()
	_playHurtAnim.play("Hurt")

func RecomputeJump() -> void:
	_jumpVel= ((2.0 * Stats.jumpHeight) / Stats.jumpToPeak) * -1
	_jumpGravity= ((-2.0 * Stats.jumpHeight) / (Stats.jumpToPeak * Stats.jumpToPeak)) * -1
	_fallGravity= ((-2.0 * Stats.jumpHeight) / (Stats.jumpTimeToGround * Stats.jumpTimeToGround)) * -1
	_variableJumpGravity = (_jumpVel * _jumpVel) / (2 * Stats.variableJumpHeight)

func PausePlayer() -> void:
	playerStates = States.PAUSED


func ReturnPlayer(upgrade: BaseUpgrade) -> void:
	upgrade.ApplyUpgradeStats(self)
	if(upgrade.WhoToApplyComponent == upgrade.ApplyToWho.Player):
		upgrade.AddComponent(self)
	#Create something that will generate the correct hitinfo
	var damageData: HitInfo = damageCalculator.CalculateDamage(Stats, GameManager.UpgradeHolder.Upgrades, self, null)
	Wand.SetUpWeapon(Stats.fireRate/Stats.fireRatePercent, damageData, (1<<0)|(1<<1)|(1<<3))
	Stats.SetMaxHealth(Stats.maxHealth + 4)
	HealthComp.SetUp(Stats.maxHealth)
	HealthComp.Heal(4)

func PlayerDeath(_hitData:HitInfo) -> void:
	playerStates = States.DEAD
	
	OnDeath.emit()
	GameManager.ChangeState(GameManager.States.GAMEOVER)

func GarderInputs() -> void:
	_horizontalInput = Input.get_axis("Left", "Right")
	if(Input.is_action_just_pressed("Jump")):
		_jumpInput = true
	_holdJumpInput = Input.is_action_pressed("Jump")
	_hasPressedDown = Input.is_action_pressed("Down")
	_shootInput = Input.is_action_pressed("Shoot")
	if(Input.is_action_just_pressed("AutoAim")):
		_autoShoot = true if !_autoShoot else false


func GetGravity(vy: float) -> float:
	if vy < 0:
		if !_holdJumpInput:
			return _variableJumpGravity
		return _jumpGravity
	return _fallGravity

# Todo fix this for rigidbody
func HandleOneWays() -> void:
	set_collision_mask_value(ONE_WAY_LAYER, !_hasPressedDown)


func _physics_process(_delta: float) -> void:
	_pauseInput = Input.is_action_just_pressed("Pause")
	match playerStates:
		States.PLAYING:
			GarderInputs()
			HandleOneWays()
			HandleWand()
			if(_pauseInput && GameManager.CurrentState != GameManager.States.UPGRADE):
				_pauseInput = false
				_pauseScreen.Enable()
		States.PAUSED:
			if(_pauseInput && GameManager.CurrentState == GameManager.States.PAUSED):
				GameManager.UnPauseGame()
				_pauseInput = false
				_pauseScreen.Disable()
		States.DEAD:
			pass

func MoveCursorWithStick() -> void:
	var stick: Vector2 = Input.get_vector("AimLeft", "AimRight", "AimUp", "AimDown")
	if stick == Vector2.ZERO:
		return
	var vp: Viewport = get_viewport()
	var pos: Vector2 = vp.get_mouse_position() + stick * 700 * get_physics_process_delta_time()
	vp.warp_mouse(pos.clamp(Vector2.ZERO, vp.get_visible_rect().size))


func HandleWand() -> void:
	MoveCursorWithStick()
	var target: Vector2 = get_global_mouse_position()
	var dir: Vector2 = target - global_position
	Wand.MoveWeapon(target);
	if(_autoShoot || _shootInput):
		var damageData: HitInfo = damageCalculator.CalculateDamage(Stats, GameManager.UpgradeHolder.Upgrades, self, null)
		Wand.SetUpWeapon(Stats.fireRate/Stats.fireRatePercent, damageData, (1<<0)|(1<<1)|(1<<3))
		Wand.TryAttack(dir, Stats.maxPierce)

func Movement(state: PhysicsDirectBodyState2D) -> void:
	var vel : Vector2 = state.linear_velocity
	if(absf(vel.x) > 0.1):
		if(!_playWalkAnim.is_playing() || _playWalkAnim.current_animation != "Walking"):
			_playWalkAnim.play("Walking")
	else:
		if(_playWalkAnim.current_animation != "Stop"):
			_playWalkAnim.play("Stop")
	# Floor and one-way detection from this step's contacts
	_isOnFloor = false
	_isOnOneWay = false
	for i: int in state.get_contact_count():
		if state.get_contact_local_normal(i).dot(Vector2.UP) > FLOOR_DOT:
			_isOnFloor = true
			var collider : Object = state.get_contact_collider_object(i)
			if collider is StaticBody2D and collider.is_in_group("OneWays"):
				_isOnOneWay = true
	# Landing resets (vel.y >= 0 so we don't reset on the frame we leave the ground)
	if _isOnFloor and vel.y >= 0.0:
		_hasJumped = false
		_jumpCount = 0
	# Gravity
	vel.y += GetGravity(vel.y) * state.step
	# Jump
	if _jumpInput:
		if _jumpCount < Stats.maxJumps:
			vel.y = _jumpVel
			_hasJumped = true
			_jumpCount += 1
		_jumpInput = false

	# Horizontal movement
	vel.x = _horizontalInput * Stats.speed * Stats.speedPercent
	state.linear_velocity = vel


func HandleLifeSteal(hitData: HitInfo) -> void:
	var currentLifeSteal: float = Stats.lifeSteal
	var healAmount: float = 0
	healAmount = hitData.damage * (currentLifeSteal / 100)
	HealthComp.Heal(healAmount)


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	match playerStates:
		States.PLAYING:
			Movement(state)
			pass
		States.PAUSED:
			state.linear_velocity = Vector2.ZERO
			pass
		States.DEAD:
			state.linear_velocity = Vector2.ZERO
			pass


func OnStart() -> void:
	#Create something that will generate the correct hitinfo
	var damageData: HitInfo = damageCalculator.CalculateDamage(Stats, GameManager.UpgradeHolder.Upgrades, self, null)
	Wand.SetUpWeapon(Stats.fireRate/Stats.fireRatePercent, damageData, (1<<0)|(1<<1)|(1<<3))


func OnPickUpAreaAreaEntered(area: Area2D) -> void:
	var pickup: BasePickup = area as BasePickup
	if(pickup != null):
		pickup.OnPickUp()
