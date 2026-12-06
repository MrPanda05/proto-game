class_name UpgradeCount
extends MarginContainer

@onready var Icon: TextureRect = $Panel/TextureRect
@onready var CountText: Label = $Panel/Label
var _myUpgrade: BaseUpgrade

func _ready() -> void:
	GameManager.UpgradeHolder.OnStacksChanged.connect(UpdateCount)

func SetUp(icon: Texture2D, count: int, upgrade: BaseUpgrade) -> void:
	Icon.texture = icon
	CountText.text = str(count)
	_myUpgrade = upgrade

func UpdateCount(upgrade: BaseUpgrade, stacks: int) -> void:
	if(upgrade == _myUpgrade):
		CountText.text = str(stacks)
