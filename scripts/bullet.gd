extends Node2D

var velocity := Vector2.ZERO


func _draw() -> void:
	draw_rect(Rect2(-3.0, -8.0, 6.0, 16.0), Color(1.0, 1.0, 0.4))
