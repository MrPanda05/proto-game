class_name RerollButton
extends PanelContainer

signal OnRerollClicked

var _current_style : StyleBox
var _new_style : StyleBoxFlat
var _baseColor: Color
const HIGHLIGHT_COLOR : Color = Color(0.878, 0.306, 0.0, 1.0)
@onready var _button: Button = $Button
@onready var _effect: ButtonHoverEffect = $ButtonHoverEffect
@onready var _insideBox: Panel = $MarginContainer/VBoxContainer/Panel


func _ready() -> void:
	_current_style = get_theme_stylebox("panel")
	_new_style = _current_style.duplicate() as StyleBoxFlat
	_baseColor = _new_style.border_color
	_button.focus_entered.connect(SetHighlight.bind(true))
	_button.focus_exited.connect(SetHighlight.bind(false))
	_button.mouse_entered.connect(_button.grab_focus)

func SetHighlight(on: bool) -> void:
	if (on): 
		_effect.StartGrowAnim()
	else: 
		_effect.StartShrinkAnim()
	_new_style.border_color = HIGHLIGHT_COLOR if on else _baseColor
	add_theme_stylebox_override("panel", _new_style)
	_insideBox.add_theme_stylebox_override("panel", _new_style)

func OnButtonButtonDown() -> void:
	OnRerollClicked.emit()

func UpdateStyleColor(newColor: Color) -> void:
	_new_style.border_color = newColor
	add_theme_stylebox_override("panel", _new_style)
	_insideBox.add_theme_stylebox_override("panel", _new_style)
