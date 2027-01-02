extends Area2D

var lifespan = 2
var enemies_in_range = []

func _process(delta: float) -> void:
	lifespan -= delta
	if lifespan <= 0:
		for i in enemies_in_range:
			if is_instance_valid(i):
				i.modulate = Color("ffffff")
				i.speed = 120
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		enemies_in_range.append(area)
		area.modulate = Color("7ce9ff")
		area.speed = area.normal_speed / 2


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		enemies_in_range.erase(area)
		area.modulate = Color("ffffff")
		area.speed = area.normal_speed
