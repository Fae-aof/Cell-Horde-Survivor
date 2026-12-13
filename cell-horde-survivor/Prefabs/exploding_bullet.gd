extends Area2D

var ruby_set = preload("res://Resources/Parts/Part Sets/Ruby Set.tres")

@onready var explosion: Area2D = $Explosion
@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var explosion_sprite = preload("res://Prefabs/radius_sprite.tscn")

var speed = 700
var direction
var damage = 2
var exploding_damage = 1
var penetration = 0

func _physics_process(delta: float) -> void:
	position += direction * speed * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		area.take_damage(damage)
		if penetration <= 0:
			speed = 0
			sprite_2d.hide()
			monitoring = false
			explode()
			var radius = explosion_sprite.instantiate()
			get_parent().add_child(radius)
			radius.global_position = global_position
			await get_tree().create_timer(0.1).timeout
			queue_free()
		penetration -= 1
	if ruby_set.part_array[1] == true:
		if area.is_in_group("point"):
			GameManager.gold_picked_up.emit(area.value)
			GameManager.gold += area.value 
			GameManager.score += area.value
			area.queue_free()
	
func explode():
	explosion.monitoring = true
	

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_explosion_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		area.take_damage(exploding_damage)
