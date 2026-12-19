class_name AspectRatio
extends MarginContainer


@onready var options: OptionButton = $HBoxContainer/OptionButton

func _ready() -> void:
	OnOptionButtonItemSelected(GameManager.GameData.resolution)
	options.select(GameManager.GameData.resolution)

func OnOptionButtonItemSelected(index: int) -> void:
	var res_text: String = options.get_item_text(index)
	var cleaned: String = res_text.to_lower().replace("×", "x").replace(" ", "")
	var parts: PackedStringArray = cleaned.split("x")
	if parts.size() != 2 or not parts[0].is_valid_int() or not parts[1].is_valid_int():
		push_warning("Invalid resolution text: '%s'" % res_text)
		return
	DisplayServer.window_set_size(Vector2i(parts[0].to_int(), parts[1].to_int()))
	GameManager.GameData.resolution = index
	GameManager.SaveData()
