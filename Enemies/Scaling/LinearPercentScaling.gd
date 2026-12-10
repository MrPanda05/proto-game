class_name LinearPercentScalling
extends ScalingFactor


@export_range(0, 1, 0.05) var percentage: float = 0.05
@export var scalingWave: int = 5

func GetScalingFactor(currentWave: int, baseStat: float) -> float:
	var jump: int = floori(currentWave/scalingWave)
	var totalPercente: float = percentage * currentWave
	return baseStat * (totalPercente + 1) + jump
