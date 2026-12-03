extends Node2D

@onready var enemy_scene = preload("res://Prefabs/Enemy.tscn")

var count = 0

func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
	enemy.global_position = global_position
