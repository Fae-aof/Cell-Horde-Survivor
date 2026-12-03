extends Node2D

@onready var parent_spawner: Node2D = $"Parent Spawner"

var spawners
var cooldown = 1

func _ready() -> void:
	spawners = parent_spawner.get_children()
	
func _process(delta: float) -> void:
	cooldown -= delta
	if cooldown <= 0:
		spawners[randi_range(0, spawners.size()-1)].spawn_enemy()
		print("done")
		cooldown = 1
