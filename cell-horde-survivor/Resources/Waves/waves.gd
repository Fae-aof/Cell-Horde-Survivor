extends Resource

class_name Wave

@export var number : int
@export var cooldown : float
@export var milestone : int
@export var enemies : Array[PackedScene]
@export var enemy_keys : Array[String]
@export var gold_gain : int 

var gold_dict = {"normal" : 1, "big" : 3, "fast" : 2, "shoot" : 3, "buffed" : 2}

func _init() -> void:
	calculate_gain.call_deferred()
	
func calculate_gain():
	gold_gain = 0
	var enemy_num = enemies.size()
	var rounds = floori(milestone/enemy_num)
	var extra = milestone % enemy_num
	for i in enemy_keys:
		gold_gain += gold_dict[i]
	gold_gain = gold_gain * rounds
	for i in enemy_keys:
		if extra <= 0:
			return
		else:
			gold_gain += gold_dict[i]
			extra -= 1
