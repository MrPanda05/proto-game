class_name DefaultScaling
extends ScalingFactor

@export var scalingWave: int = 5
@export var linearScaling: float = 3

func GetScalingFactor(currentWave: int, baseStat: float) -> float:
	var jump: int = floori(currentWave/scalingWave)
	return (linearScaling*currentWave + baseStat) + jump
