extends Node

var max_health = 10
var health = 10

var score = 0
var score_milestone = 5

signal level_up 

func lose_health(damage : int):
	health -= damage

func restart():
	health = max_health
	score = 0
	score_milestone = 5

func _process(delta: float) -> void:
	if score >= score_milestone:
		emit_signal("level_up")
		get_tree().paused = true
