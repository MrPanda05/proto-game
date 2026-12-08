class_name RandomLevel
extends Node2D

@export var _levels: Array[PackedScene]


func _ready() -> void:
	var index: int = randi_range(0, _levels.size()-1)
	var instance: TileMapLayer = _levels[index].instantiate()
	instance.global_position = Vector2.ZERO
	instance.position = Vector2.ZERO
	add_child(instance)
	
