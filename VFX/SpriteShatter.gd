class_name SpriteShatter
extends Node2D

const GRAVITY: float = 900.0

var _pieces: Array[Sprite2D] = []
var _vel: Array[Vector2] = []
var _spin: Array[float] = []
var _age: float = 0.0
var _life: float = 0.8


static func Spawn(source: Sprite2D, hitDir: Vector2 = Vector2.ZERO, color: Color = Color.WHITE, cols: int = 4, rows: int = 4) -> void:
	if source == null or source.texture == null:
		return
	var shatter: SpriteShatter = SpriteShatter.new()
	source.get_tree().current_scene.add_child(shatter)
	shatter.global_position = source.global_position
	shatter._Build(source, hitDir, cols, rows, color)


func _Build(source: Sprite2D, hitDir: Vector2, cols: int, rows: int, color: Color) -> void:
	var tex: Texture2D = source.texture
	var texSize: Vector2 = tex.get_size()
	var cell: Vector2 = texSize / Vector2(cols, rows)
	var scl: Vector2 = source.global_scale
	var rot: float = source.global_rotation
	var push: Vector2 = hitDir.normalized() if hitDir.length() > 0.01 else Vector2.ZERO
	for r: int in range(rows):
		for c: int in range(cols):
			var piece: Sprite2D = Sprite2D.new()
			piece.texture = tex
			piece.hframes = cols
			piece.vframes = rows
			piece.frame = r * cols + c
			piece.texture_filter = source.texture_filter
			piece.scale = scl
			piece.rotation = rot
			piece.self_modulate = color
			var localPx: Vector2 = Vector2(c + 0.5, r + 0.5) * cell - texSize * 0.5
			piece.position = ((localPx + source.offset) * scl).rotated(rot)
			add_child(piece)
			_pieces.append(piece)
			var outward: Vector2 = piece.position.normalized() if piece.position.length() > 0.01 else Vector2.UP
			_vel.append(outward * randf_range(60.0, 200.0) \
				+ push * randf_range(120.0, 260.0) \
				+ Vector2(0.0, -randf_range(40.0, 140.0)))
			_spin.append(randf_range(-8.0, 8.0))


func _process(delta: float) -> void:
	_age += delta
	var fade: float = clampf(1.0 - (_age / _life - 0.5) * 2.0, 0.0, 1.0)
	for i: int in range(_pieces.size()):
		_vel[i].y += GRAVITY * delta
		_pieces[i].position += _vel[i] * delta
		_pieces[i].rotation += _spin[i] * delta
		_pieces[i].modulate.a = fade
	if _age >= _life:
		queue_free()
