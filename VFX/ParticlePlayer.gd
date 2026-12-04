class_name ParticlePlayer
extends Node2D

@onready var _cpuParticle: CPUParticles2D = $CPUParticles2D
@export var _autoStart: bool = false
@export var _oneShot: bool = true

func _ready() -> void:
	if(_autoStart):
		initialize()

func initialize() -> void:
	if(_cpuParticle == null): return
	_cpuParticle.one_shot = _oneShot
	_cpuParticle.emitting = true


func OnCpuParticles2dFinished() -> void:
	if(_oneShot):
		queue_free()
