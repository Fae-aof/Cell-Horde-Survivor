extends Node

var max_health = 10
var health = 10

var score = 0

func lose_health(damage : int):
	health -= damage

func restart():
	health = max_health
	score = 0
