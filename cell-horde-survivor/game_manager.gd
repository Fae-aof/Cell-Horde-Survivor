extends Node

#layer notes:
# 0 - ground effects
# 1 - shadows
# 2 - coins/items
# 3 - enemies
# 4 - player


var player

var jade_set = preload("res://Resources/Parts/Part Sets/Jade Set.tres")
var stats = preload("res://Resources/Stats/player_stats.tres")

var wave = 0
var highest_wave = 0

var max_health = 10
var health = 10

var gold = 200
#var score_milestone = 5
var score = 0

signal gold_picked_up
signal level_up 
signal update_parts

var heart_drop = 0
var magnet_drop = 0

var jade_mito = false
var jade_golgi = false

var revealable_cards = 0
signal card_revealed

func lose_health(damage : int):
	if player.invincible:
		return
	if player != null:
		player.lost_health()
	health -= damage
	var health_percent = health/max_health
	if jade_set.part_array[3] and health_percent < 0.25 and !jade_mito:
		stats.stats_dict["move_speed"] += 100
		jade_mito = true
	if jade_set.part_array[4] and health_percent < 0.35 and !jade_golgi:
		jade_golgi = true
		stats.stats_dict["cooldown"] += 0.3
	
func gain_health(damage : int):
	health += damage
	health = clamp(health, 0, max_health)
	var health_percent = health/max_health
	if jade_set.part_array[3] and health_percent >= 0.25 and jade_mito:
		stats.stats_dict["move_speed"] -= 50
		jade_mito = false
	if jade_set.part_array[4] and health_percent >= 0.35 and jade_golgi:
		stats.stats_dict["cooldown"] -= 0.3
		jade_golgi = false

func restart():
	health = max_health
	gold = 0
	score = 0
	#score_milestone = 5

func update_highest_wave():
	highest_wave = max(highest_wave, wave)
	wave = 0
