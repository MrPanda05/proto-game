class_name ButtonHoverEffect
extends Node


@export var restScale: Vector2 = Vector2.ONE
@export var hoverScale: Vector2 = Vector2(1.1, 1.1)
@export var squashScale: Vector2 = Vector2(1.15, 0.9)
@export var timeSpeed: float = 0.2
@export var alsoFocus: bool = true
@export var manual: bool = false
var _tween: Tween = null

var _controlNode: Control

func _ready() -> void:
	_controlNode = get_parent() as Control
	_controlNode.offset_transform_enabled = true
	if(!manual):
		if(alsoFocus):
			_controlNode.focus_entered.connect(StartGrowAnim)
			_controlNode.focus_exited.connect(StartShrinkAnim)
		_controlNode.mouse_entered.connect(StartGrowAnim)
		_controlNode.mouse_exited.connect(StartShrinkAnim)


func StartGrowAnim() -> void:
	if(alsoFocus):
		_controlNode.grab_focus()
	if(_tween != null):
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_controlNode, ^"offset_transform_scale", hoverScale, timeSpeed).set_ease(Tween.EASE_OUT)\
	.set_trans(Tween.TRANS_BACK)


func StartShrinkAnim() -> void:
	if(_tween != null):
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_controlNode, ^"offset_transform_scale", restScale, timeSpeed).set_ease(Tween.EASE_OUT)\
	.set_trans(Tween.TRANS_BACK)
