class_name DamageCalculator
extends Node


func CalculateDamage(stats: StatsComponent, upgrades: Array[BaseUpgrade], source:Node, attacker: Node) -> HitInfo:
	var hitData: HitInfo = HitInfo.new()
	hitData.Source = source
	hitData.Attacker = attacker
	hitData.Upgrades = upgrades
	hitData.damage = stats.damage
	var doesCrict: bool = CalculateCritChance(stats)
	if(doesCrict):
		hitData.critic = true
		hitData.damage = CalculateCritDamage(stats, stats.damage)
		var doesSuperCrit: bool = CalculateSuperCritChance(stats)
		if(doesSuperCrit):
			hitData.superCrict = true
			hitData.damage = CalculateSuperCritDamage(stats, CalculateCritDamage(stats, stats.damage))
	return hitData


func CalculateCritDamage(stats: StatsComponent, currentDamage: float) -> float:
	if(stats == null): return 1
	var playerStats: PlayerStatsComponent = stats as PlayerStatsComponent
	if(playerStats == null): return 1
	return currentDamage * (playerStats.critDamageMultiplier + 1)

func CalculateSuperCritDamage(stats: StatsComponent, currentDamage: float) -> float:
	if(stats == null): return 1
	var playerStats: PlayerStatsComponent = stats as PlayerStatsComponent
	if(playerStats == null): return 1
	var stacks: int = GameManager.UpgradeHolder.GetStacks("7")
	playerStats.SetSuperCritDamageMultiplier(playerStats.referenceStats.superCritDamageMultiplier * (1 + 0.05*stacks))
	return currentDamage * playerStats.superCritDamageMultiplier


func CalculateCritChance(stats: StatsComponent) -> bool:
	if(stats == null): return false
	var playerStats: PlayerStatsComponent = stats as PlayerStatsComponent
	if(playerStats == null): return false
	return randf() * 100.0 < playerStats.critChance

func CalculateSuperCritChance(stats: StatsComponent) -> bool:
	if(stats == null): return false
	var playerStats: PlayerStatsComponent = stats as PlayerStatsComponent
	if(playerStats == null): return false
	if(playerStats.superCritChance <= 0): return false
	return randf() * 100.0 < playerStats.critChance
