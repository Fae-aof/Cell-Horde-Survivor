extends Area2D

var lifespan = 2
var enemies_in_range = []

func _process(delta: float) -> void:
	lifespan -= delta
	if lifespan <= 0:
		for i in enemies_in_range:
			if is_instance_valid(i):
				i.modulate = Color("ffffff")
				i.poisoned = false
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		enemies_in_range.append(area)
		area.modulate = Color("85ff7d")
		area.take_damage(0.5)
		area.poisoned = true
		area.poison(0.5)


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		enemies_in_range.erase(area)
		area.modulate = Color("ffffff")
		area.poisoned = false
