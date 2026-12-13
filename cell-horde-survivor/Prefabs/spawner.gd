extends Node2D


var min 
var max

func _ready() -> void:
	min = get_node("Min").global_position
	max = get_node("Max").global_position

func spawn_enemy(enemy_scene : PackedScene):
	min = get_node("Min").global_position
	max = get_node("Max").global_position
	var enemy = enemy_scene.instantiate()
	enemy.global_position.x = randf_range(min.x, max.x)
	enemy.global_position.y = randf_range(min.y, max.y)
	get_parent().get_parent().get_parent().add_child(enemy)
