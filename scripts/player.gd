extends Node2D

const SPEED := 300.0
const FIRE_INTERVAL := 0.18

var main
var cooldown := 0.0


func _process(delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += dir * SPEED * delta
	position.x = clampf(position.x, 20.0, 460.0)
	position.y = clampf(position.y, 20.0, 620.0)
	cooldown -= delta
	if cooldown <= 0.0 and Input.is_action_pressed("ui_accept"):
		cooldown = FIRE_INTERVAL
		main.spawn_bullet(position + Vector2(0.0, -20.0))


func _draw() -> void:
	var points := PackedVector2Array([
		Vector2(0.0, -18.0),
		Vector2(12.0, 14.0),
		Vector2(0.0, 6.0),
		Vector2(-12.0, 14.0),
	])
	draw_colored_polygon(points, Color(0.3, 0.8, 1.0))
