# HeroDanger

A minimal shoot-'em-up made with Godot 4 (GDScript). No external assets: all
ships, bullets, and the starfield are drawn in code.

## Controls

- **Arrow keys**: move the ship
- **Space** (or Enter): shoot
- **Space/Enter** on game over: restart

## Rules

- Enemies spawn at the top and drift down with a sine-wave sway.
- Each destroyed enemy is worth 100 points.
- You have 3 lives; colliding with an enemy costs one life.

## Run

1. Open [Godot](https://godotengine.org/download) 4.x.
2. Import `project.godot` (Project > Import).
3. Press F5 to play.

## Structure

- `scenes/Main.tscn` — single root `Node2D` with `scripts/main.gd`.
- `scripts/main.gd` — game loop: spawning, movement, collisions, HUD, starfield.
- `scripts/player.gd` — player ship: movement and firing.
- `scripts/bullet.gd`, `scripts/enemy.gd` — data + `_draw()` only;
  `main.gd` moves them and checks collisions by distance, so no physics
  setup is required.
