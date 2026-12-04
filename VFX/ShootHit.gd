class_name Particle

extends Node2D

@onready var _cpuParticle = $CPUParticles2D

func initialize() -> void:
	_cpuParticle.emitting = true
