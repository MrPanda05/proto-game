class_name UpgradeBox
extends PanelContainer

signal OnUpgradePicked(upgrade: BaseUpgrade)

@export var currentUpgrade: BaseUpgrade
@onready var _upgradName: Label = $MarginContainer/VBoxContainer/UpgradeName
@onready var _upgradeDescription: Label = $MarginContainer/VBoxContainer/UpgradeDescriptioon
@onready var _upgradeIcon: TextureRect = $MarginContainer/VBoxContainer/Panel/UpgradeImage
@onready var _upgradeBox: UpgradeBox = $"."
@onready var _insideBox: Panel = $MarginContainer/VBoxContainer/Panel
var _current_style : StyleBox
var _new_style : StyleBoxFlat
var _previousColor: Color

func _ready() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon
	_current_style = _upgradeBox.get_theme_stylebox("panel")
	_new_style = _current_style.duplicate() as StyleBoxFlat

func updateUpgrade() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon
	match currentUpgrade.rarity:
		0:
			UpdateStyleColor(Color(1.0, 1.0, 1.0, 1.0))
		1:
			UpdateStyleColor(Color(0.0, 1.0, 0.0, 1.0))
		2:
			UpdateStyleColor(Color(0.407, 0.0, 0.94, 1.0))

func UpdateStyleColor(newColor: Color) -> void:
	_new_style.border_color = newColor
	_upgradeBox.add_theme_stylebox_override("panel", _new_style)
	_insideBox.add_theme_stylebox_override("panel", _new_style)

func OnButtonButtonDown() -> void:
	OnUpgradePicked.emit(currentUpgrade)


func OnMouseEntered() -> void:
	_previousColor = _new_style.border_color
	UpdateStyleColor(Color(0.878, 0.306, 0.0, 1.0))


func OnMouseExited() -> void:
	UpdateStyleColor(_previousColor)
