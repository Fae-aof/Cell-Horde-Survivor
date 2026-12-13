extends Node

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

func lose_health(damage : int):
	health -= damage
	
func gain_health(damage : int):
	health += damage
	health = clamp(health, 0, max_health)

func restart():
	health = max_health
	gold = 0
	score = 0
	#score_milestone = 5

func update_highest_wave():
	highest_wave = max(highest_wave, wave)
	wave = 0
