class_name RerollButton
extends PanelContainer

signal OnRerollClicked

var _current_style : StyleBox
var _new_style : StyleBoxFlat
var _previousColor: Color
@onready var _insideBox: Panel = $MarginContainer/VBoxContainer/Panel


func _ready() -> void:
	_current_style = get_theme_stylebox("panel")
	_new_style = _current_style.duplicate() as StyleBoxFlat

func OnButtonButtonDown() -> void:
	OnRerollClicked.emit()

func UpdateStyleColor(newColor: Color) -> void:
	_new_style.border_color = newColor
	add_theme_stylebox_override("panel", _new_style)
	_insideBox.add_theme_stylebox_override("panel", _new_style)
	

func OnMouseEntered() -> void:
	_previousColor = _new_style.border_color
	UpdateStyleColor(Color(0.878, 0.306, 0.0, 1.0))


func OnMouseExited() -> void:
	UpdateStyleColor(_previousColor)
