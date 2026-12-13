extends Node2D

@onready var upgrade: CanvasLayer = $Upgrade
@onready var main_ui: CanvasLayer = $"Main UI"
@onready var parent_spawner: Node2D = $"Player/Parent Spawner"

@export var wave_list : Array[Wave]
var spawners
var cooldown = 2
var cooldown_value = 2
var enemy_list = []
var enemy_index = 0

var enemy_count = 0
var milestone = 20

var endless = false

func _ready() -> void:
	var wave
	if GameManager.wave != 0:
		for i in GameManager.wave:
			if wave != null:
				GameManager.gold += wave.gold_gain
			wave = wave_list.pop_front()
	else:
		wave = wave_list.pop_front()
	if wave != null:
		enemy_index = 0
		main_ui.update_wave(wave.number)
		GameManager.wave = wave.number
		milestone = wave.milestone
		cooldown_value = wave.cooldown
		enemy_list = wave.enemies
	spawners = parent_spawner.get_children()
	
func _process(delta: float) -> void:
	cooldown -= delta
	if cooldown <= 0:
		spawn_enemy()
	#if GameManager.gold >= GameManager.score_milestone:
		#main_ui.update_text()
		#upgrade.show()
		#get_tree().paused = true

func spawn_enemy():
	var number = randi_range(0, spawners.size()-1)
	var enemy_scene = enemy_list[enemy_index]
	enemy_index += 1
	if enemy_index >= enemy_list.size():
		enemy_index = 0
	spawners[number].spawn_enemy(enemy_scene)
	cooldown = cooldown_value
	enemy_count += 1
	if !endless and enemy_count >= milestone:
		update()
		enemy_count = 0

func update():
	var wave = wave_list.pop_front()
	if wave != null:
		enemy_index = 0
		main_ui.update_wave(wave.number)
		GameManager.wave = wave.number
		milestone = wave.milestone
		cooldown_value = wave.cooldown
		enemy_list = wave.enemies
	else:
		endless = true
		main_ui.update_wave(-1)
		
