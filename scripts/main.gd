extends Node2D

const VIEW_W := 480.0
const VIEW_H := 640.0
const ENEMY_SPAWN_INTERVAL := 0.9
const BULLET_SPEED := -420.0
const ENEMY_SPEED := 140.0
const HIT_DIST := 18.0

var player
var bullets = []
var enemies = []
var stars = []
var score := 0
var lives := 3
var game_over := false
var spawn_timer := 0.0
var rng := RandomNumberGenerator.new()


func _ready() -> void:
	rng.randomize()
	player = preload("res://scripts/player.gd").new()
	player.main = self
	add_child(player)
	player.position = Vector2(VIEW_W / 2.0, VIEW_H - 60.0)
	for i in 40:
		stars.append({
			"pos": Vector2(rng.randf_range(0.0, VIEW_W), rng.randf_range(0.0, VIEW_H)),
			"speed": rng.randf_range(40.0, 120.0),
		})


func _process(delta: float) -> void:
	if not game_over:
		spawn_timer -= delta
		if spawn_timer <= 0.0:
			spawn_timer = ENEMY_SPAWN_INTERVAL
			spawn_enemy()
		update_bullets(delta)
		update_enemies(delta)
		check_collisions()
		update_stars(delta)
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if game_over and event.is_action_pressed("ui_accept"):
		get_tree().reload_current_scene()


func spawn_enemy() -> void:
	var enemy = preload("res://scripts/enemy.gd").new()
	enemy.speed = ENEMY_SPEED * rng.randf_range(0.8, 1.4)
	enemy.position = Vector2(rng.randf_range(30.0, VIEW_W - 30.0), -20.0)
	add_child(enemy)
	enemies.append(enemy)


func spawn_bullet(pos: Vector2) -> void:
	var bullet = preload("res://scripts/bullet.gd").new()
	bullet.position = pos
	bullet.velocity = Vector2(0.0, BULLET_SPEED)
	add_child(bullet)
	bullets.append(bullet)


func update_bullets(delta: float) -> void:
	var surviving = []
	for bullet in bullets:
		bullet.position += bullet.velocity * delta
		if bullet.position.y < -20.0:
			bullet.queue_free()
		else:
			surviving.append(bullet)
	bullets = surviving


func update_enemies(delta: float) -> void:
	var surviving = []
	for enemy in enemies:
		enemy.position.y += enemy.speed * delta
		enemy.position.x += sin(enemy.position.y * 0.02) * 30.0 * delta
		if enemy.position.y > VIEW_H + 20.0:
			enemy.queue_free()
		else:
			surviving.append(enemy)
	enemies = surviving


func update_stars(delta: float) -> void:
	for star in stars:
		star.pos.y += star.speed * delta
		if star.pos.y > VIEW_H:
			star.pos.y = 0.0
			star.pos.x = rng.randf_range(0.0, VIEW_W)


func check_collisions() -> void:
	var surviving = []
	for bullet in bullets:
		var hit := false
		for enemy in enemies:
			if bullet.position.distance_to(enemy.position) < HIT_DIST:
				enemies.erase(enemy)
				enemy.queue_free()
				score += 100
				hit = true
				break
		if hit:
			bullet.queue_free()
		else:
			surviving.append(bullet)
	bullets = surviving
	for enemy in enemies.duplicate():
		if player.position.distance_to(enemy.position) < HIT_DIST:
			enemies.erase(enemy)
			enemy.queue_free()
			lose_life()
			if game_over:
				break


func lose_life() -> void:
	lives -= 1
	if lives <= 0:
		game_over = true
		player.visible = false
		player.set_process(false)


func _draw() -> void:
	for star in stars:
		draw_circle(star.pos, 1.5, Color(1.0, 1.0, 1.0, 0.5))
	var font := ThemeDB.fallback_font
	draw_string(font, Vector2(16.0, 28.0), "Score: %d" % score, HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
	draw_string(font, Vector2(16.0, 52.0), "Lives: %d" % lives, HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
	if game_over:
		draw_string(font, Vector2(140.0, VIEW_H / 2.0), "GAME OVER", HORIZONTAL_ALIGNMENT_LEFT, -1, 32)
		draw_string(font, Vector2(110.0, VIEW_H / 2.0 + 40.0), "Press Space/Enter to restart", HORIZONTAL_ALIGNMENT_LEFT, -1, 18)
