extends Node

var max_health = 10
var health = 10

var gold = 50
var score_milestone = 5
var score = 5

signal level_up 

func lose_health(damage : int):
	health -= damage

func restart():
	health = max_health
	gold = 0
	score_milestone = 5

func _process(delta: float) -> void:
	if score >= score_milestone:
		emit_signal("level_up")
		get_tree().paused = true
