extends Node2D

@onready var parent_spawner: Node2D = $"Parent Spawner"
@onready var upgrade: CanvasLayer = $Upgrade

var spawners
var cooldown = 2

func _ready() -> void:
	spawners = parent_spawner.get_children()
	
func _process(delta: float) -> void:
	cooldown -= delta
	if cooldown <= 0:
		var number = randi_range(0, spawners.size()-1)
		print(number)
		spawners[number].spawn_enemy()
		cooldown = 2
	if GameManager.score >= 5:
		upgrade.show()
		get_tree().paused = true
		
