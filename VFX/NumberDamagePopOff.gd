class_name NumberDamagePopOff
extends Node2D

@onready var textLabel: Label = $Label

func ShowDamage(hitData: HitInfo) -> void:
	textLabel.text = str(ceili(hitData.damage))
	textLabel.add_theme_color_override("font_color", Color.RED)
	if(hitData.critic && !hitData.superCrict):
		textLabel.add_theme_color_override("font_color", Color.AQUA)
	if(hitData.superCrict):
		textLabel.add_theme_color_override("font_color", Color.DARK_ORCHID)

	var angle : float = randf() * TAU
	var target : Vector2 = global_position + Vector2.from_angle(randf() * TAU) * randf_range(25.0, 55.0)

	var tween : Tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "global_position", target, 0.6)
	tween.tween_property(self, "modulate:a", 0.0, 0.6)
	await tween.finished
	queue_free()
