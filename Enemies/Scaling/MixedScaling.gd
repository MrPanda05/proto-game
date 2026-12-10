class_name MixedScaling
extends ScalingFactor

@export_range(0, 1, 0.05) var linearPercent: float = 0.4
@export_range(0, 1, 0.05) var expPercent: float = 0.25
@export var scalingWave: int = 5

func GetScalingFactor(currentWave: int, baseStat: float) -> float:
	var jump: int = floori(currentWave/scalingWave)
	var linear:float  = 1 + (linearPercent * currentWave)
	var expValue:float = pow(1+expPercent, jump)
	return baseStat * linear * expValue
