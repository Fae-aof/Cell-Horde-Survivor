extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D

@export var move_speed = 200

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * move_speed
	if velocity.x > 0:
		sprite.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
