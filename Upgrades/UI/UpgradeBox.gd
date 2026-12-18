class_name UpgradeBox
extends PanelContainer

signal OnUpgradePicked(upgrade: BaseUpgrade)

@export var currentUpgrade: BaseUpgrade
@onready var _upgradName: Label = $MarginContainer/VBoxContainer/UpgradeName
@onready var _upgradeDescription: Label = $MarginContainer/VBoxContainer/UpgradeDescriptioon
@onready var _upgradeIcon: TextureRect = $MarginContainer/VBoxContainer/Panel/UpgradeImage
@onready var _upgradeBox: UpgradeBox = $"."
@onready var _insideBox: Panel = $MarginContainer/VBoxContainer/Panel
@onready var _button : Button = $Button
@onready var _effect: ButtonHoverEffect = $ButtonHoverEffect
@export var _highlightable: bool = true
var _current_style : StyleBox
var _new_style : StyleBoxFlat
var _previousColor: Color
const HIGHLIGHT_COLOR : Color = Color(0.878, 0.306, 0.0, 1.0)
var _rarityColor: Color
var _highlighted: bool = false


func _ready() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon
	_current_style = _upgradeBox.get_theme_stylebox("panel")
	_new_style = _current_style.duplicate() as StyleBoxFlat
	_rarityColor = _new_style.border_color
	if(!_highlightable):
		_button.disabled = true

func updateUpgrade() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon
	match currentUpgrade.rarity:
		0:
			_rarityColor = Color(1.0, 1.0, 1.0, 1.0)
		1:
			_rarityColor = Color(0.0, 1.0, 0.0, 1.0)
		2:
			_rarityColor = Color(0.407, 0.0, 0.94, 1.0)
		3:
			_rarityColor = Color.GOLD
	UpdateStyleColor()

func UpdateStyleColor() -> void:
	_new_style.border_color = HIGHLIGHT_COLOR if _highlighted else _rarityColor
	_upgradeBox.add_theme_stylebox_override("panel", _new_style)
	_insideBox.add_theme_stylebox_override("panel", _new_style)

func OnButtonButtonDown() -> void:
	OnUpgradePicked.emit(currentUpgrade)


func OnButtonFocusEntered() -> void:
	if(!_highlightable) : return
	_highlighted = true
	_effect.StartGrowAnim()
	_previousColor = _new_style.border_color
	UpdateStyleColor()


func ForceFocus() -> void:
	_button.grab_focus()

func OnButtonFocusExited() -> void:
	if(!_highlightable) : return
	_highlighted = false
	_effect.StartShrinkAnim()
	UpdateStyleColor()


func OnButtonMouseEntered() -> void:
	OnButtonFocusEntered()


func OnButtonMouseExited() -> void:
	OnButtonFocusExited()
