extends Node2D


func spawn_enemy(enemy_scene : PackedScene):
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
	enemy.global_position = global_position
