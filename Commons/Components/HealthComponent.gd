class_name  HealthComponent
extends Node2D

@export var maxHealth: float
@export var currentHealth: float
@export var isDead: bool

signal OnDeath(hitData: HitInfo)
signal OnHealthChanged
signal OnMaxHealthChanged

func SetUp(newMaxHealth: float, recoverHealth: bool = false) -> void:
	isDead = false
	maxHealth = newMaxHealth
	OnMaxHealthChanged.emit()
	if(recoverHealth):
		currentHealth = maxHealth
		OnHealthChanged.emit()

func Heal(amount: float)-> void:
	if(isDead): return
	currentHealth = clamp(currentHealth + amount, 0, maxHealth)
	OnHealthChanged.emit()

func TakeDamage(damage: float, hitData: HitInfo = null) -> void:
	if(isDead): return
	currentHealth -= damage
	if(currentHealth <= 0):
		isDead = true
		OnDeath.emit(hitData)
	OnHealthChanged.emit()
