extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D

@onready var bullet_scene = preload("res://Prefabs/bullet.tscn")

@export var move_speed = 200

var input_direction
var shoot_direction = Vector2(1, 0)
var timer = 0

func get_input():
	input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * move_speed
	if input_direction != Vector2(0, 0):
		shoot_direction = input_direction
	if velocity.x > 0:
		sprite.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true

func shoot():	
	var bullet = bullet_scene.instantiate()
	bullet.direction = shoot_direction
	add_child(bullet)

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
	timer += delta
	if timer > 1:
		shoot()
		timer = 0


func _on_pick_up_area_entered(area: Area2D) -> void:
	if area.is_in_group("point"):
		GameManager.score += area.value
		area.queue_free()
