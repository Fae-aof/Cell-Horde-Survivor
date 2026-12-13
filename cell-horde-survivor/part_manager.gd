extends Node2D

@onready var player: CharacterBody2D = $"../Player"

#gold - on picking up gold, ruby - on hit, lapis - on attack
@export var sets : Array[Set]

var current_set 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.connect("gold_picked_up", activate)
	GameManager.connect("update_parts", update_sets)

func update_sets(set_num : int, part : int):
	for i in sets:
		i.part_array[part] = false
	sets[set_num].part_array[part] = true

func activate(value : int):
	current_set = sets[0]
	if current_set.part_array[0]:
		if chance(0.1):
			GameManager.gain_health(1)
	if current_set.part_array[1]:
		if chance(0.15):
			GameManager.gold += value

func attack():
	current_set = sets[2]
	

func chance(percentage : float):
	var random = randf_range(0, 1)
	if random <= percentage:
		return true
	else:
		return false
