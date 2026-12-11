class_name SlowScalling
extends ScalingFactor


@export var scalingWave: int = 5

func GetScalingFactor(currentWave: int, baseStat: float) -> float:
	var jump: int = floori(currentWave/scalingWave)
	return sqrt(currentWave) + baseStat
