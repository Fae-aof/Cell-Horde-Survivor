extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $"Pick Up/CollisionShape2D"
@onready var health_bar: ProgressBar = $"Health Bar"


@export var move_speed = 200

#attack management
@export var attack_list : Array[Attack]

@onready var pick_up_sound: AudioStreamPlayer2D = $"Pick Up Sound"
@onready var hurt_sound: AudioStreamPlayer2D = $"Hurt Sound"

var input_direction
var shoot_direction = Vector2(1, 0)
var timers = []
var damage_modifier = 0
var bullet_speed_modifier = 0
var cooldown_modifier = 0
var pick_up_range = 1
var penetration_modifier = 0

var gold_multiplier = 1

var stats = [move_speed, GameManager.max_health, damage_modifier, cooldown_modifier, pick_up_range,
			penetration_modifier, gold_multiplier]


func _ready() -> void:
	update_attack_timers()
	
	
func get_input():
	input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * move_speed
	if input_direction != Vector2(0, 0):
		shoot_direction = input_direction
	if velocity.x > 0:
		sprite.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true

func shoot(attack : Attack):	
	print(stats)
	if !attack.auto_aim:
		var bullet = attack.scene.instantiate()
		bullet.global_position = global_position
		bullet.damage += damage_modifier
		bullet.speed += bullet_speed_modifier
		bullet.direction = shoot_direction
		bullet.penetration += penetration_modifier
		get_parent().add_child(bullet)
	else:
		var enemy = get_nearest_enemy()
		if enemy != null:
			var bullet = attack.scene.instantiate()
			bullet.global_position = global_position
			bullet.damage += damage_modifier
			bullet.speed += bullet_speed_modifier
			bullet.direction = (enemy.global_position - global_position).normalized()
			bullet.penetration += penetration_modifier
			get_parent().add_child(bullet)

func get_nearest_enemy():
	var all_enemies = get_tree().get_nodes_in_group("enemy")
	if all_enemies == []:
		return null
	var closest_target
	var closest_distance 
	for i in all_enemies:
		var dist = global_position.distance_to(i.global_position)
		if closest_distance == null:
			closest_target = i
			closest_distance = dist
		elif dist < closest_distance:
			closest_target = i
			closest_distance = dist
	return closest_target
		
func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
	health_bar.max_value = GameManager.max_health
	health_bar.value = GameManager.health
	for i in timers.size():
		timers[i] += delta
	var timer_index = 0
	for i in attack_list:
		var cooldown = i.cooldown - cooldown_modifier
		cooldown = clamp(cooldown, 0, 100)
		if timers[timer_index] > cooldown:
			timers[timer_index] = 0
			shoot(i)
		timer_index += 1

	
func _on_pick_up_area_entered(area: Area2D) -> void:
	
	if area.is_in_group("point"):
		pick_up_sound.play()
		GameManager.gold += area.value * stats[6]
		GameManager.score += area.value * stats[6]
		area.queue_free()
	if area.is_in_group("heart"):
		pick_up_sound.play()
		GameManager.gain_health(area.value)
		area.queue_free()


func upgrade_pick_up():
	pick_up_range += 0.35
	collision.scale = Vector2(pick_up_range, pick_up_range)

func update_attack_timers():
	timers.resize(attack_list.size())
	timers.fill(0.0)
