extends Area2D

var ruby_set = preload("res://Resources/Parts/Part Sets/Ruby Set.tres")

var damage = 2
var life_span = 0.5
var start_rotation = 0

func _ready() -> void:
	rotation = start_rotation
	var tween = create_tween()
	tween.tween_property(self, "rotation_degrees", rotation_degrees + 90, 0.35)
	await get_tree().create_timer(0.5).timeout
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
