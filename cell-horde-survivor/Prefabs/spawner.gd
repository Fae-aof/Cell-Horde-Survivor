extends Node2D

@onready var enemy_scene = preload("res://Prefabs/Enemy.tscn")

func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	enemy.global_position = global_position
	add_child(enemy)
