extends Area2D

var speed = 500
var direction
var damage = 2

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

		
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.lose_health(2)
		queue_free()
