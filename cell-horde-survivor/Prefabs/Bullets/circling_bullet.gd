extends Area2D

var ruby_set = preload("res://Resources/Parts/Part Sets/Ruby Set.tres")

var damage = 1
var life_span = 2

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation_degrees += 2
	life_span -= delta
	if life_span <= 0:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		area.take_damage(damage)
	if ruby_set.part_array[1] == true:
		if area.is_in_group("point"):
			GameManager.gold_picked_up.emit(area.value)
			GameManager.gold += area.value 
			GameManager.score += area.value
			area.queue_free()
