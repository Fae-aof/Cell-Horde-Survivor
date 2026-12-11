extends Area2D

@export var value = 1

var player 
var attracted = false

func _ready() -> void:
	player = get_tree().get_nodes_in_group("player")[0]

func _process(delta: float) -> void:
	if attracted:
		var tween = create_tween()
		var target_pos = player.global_position
		var dist = global_position.distance_to(target_pos)
		tween.tween_property(self, "global_position", target_pos, dist/650)
