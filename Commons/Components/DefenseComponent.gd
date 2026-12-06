class_name DefenseComponent
extends Node

# Flat damage reduction
func DamageReduction(defense: float, damage: float) -> float:
	var finalDamage: float
	if defense > 0:
		finalDamage = damage - defense
	else:
		finalDamage = damage
	
	if finalDamage < 1:
		finalDamage = 1
	
	return finalDamage

const K: int  = 10

func DamageReduction2(defense: float, damage: float) -> float:
	var damageReduction : float = defense / (defense + K)
	var finalDamage : float = damage * damageReduction
	if finalDamage < 1:
		finalDamage = 1
	
	return finalDamage
