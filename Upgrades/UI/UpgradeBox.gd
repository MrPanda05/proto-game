class_name UpgradeBox
extends PanelContainer

signal OnUpgradePicked(upgrade: BaseUpgrade)

@export var currentUpgrade: BaseUpgrade
@onready var _upgradName: Label = $MarginContainer/VBoxContainer/UpgradeName
@onready var _upgradeDescription: Label = $MarginContainer/VBoxContainer/UpgradeDescriptioon
@onready var _upgradeIcon: TextureRect = $MarginContainer/VBoxContainer/Panel/UpgradeImage
@onready var _upgradeBox: UpgradeBox = $"."
@onready var _insideBox: Panel = $MarginContainer/VBoxContainer/Panel

func _ready() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon

func updateUpgrade() -> void:
	_upgradName.text = currentUpgrade.upgradeName
	_upgradeDescription.text = currentUpgrade.upgradeDescription
	_upgradeIcon.texture = currentUpgrade.icon
	var current_style := _upgradeBox.get_theme_stylebox("panel")
	var new_style := current_style.duplicate() as StyleBoxFlat
	match currentUpgrade.rarity:
		0:
			new_style.border_color = Color(1.0, 1.0, 1.0, 1.0)
		1:
			new_style.border_color = Color(0.0, 1.0, 0.0, 1.0)
		2:
			new_style.border_color = Color(0.407, 0.0, 0.94, 1.0)
	_upgradeBox.add_theme_stylebox_override("panel", new_style)
	_insideBox.add_theme_stylebox_override("panel", new_style)
	
func OnButtonButtonDown() -> void:
	OnUpgradePicked.emit(currentUpgrade)
