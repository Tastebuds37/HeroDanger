extends Node2D

var speed := 140.0


func _draw() -> void:
	var points := PackedVector2Array([
		Vector2(0.0, 14.0),
		Vector2(14.0, 0.0),
		Vector2(0.0, -14.0),
		Vector2(-14.0, 0.0),
	])
	draw_colored_polygon(points, Color(1.0, 0.4, 0.4))
