extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $"Pick Up/CollisionShape2D"
@onready var health_bar: ProgressBar = $"Health Bar"
@onready var shadow: Sprite2D = $Shadow

#stats
@onready var stats = preload("res://Resources/Stats/player_stats.tres")
@onready var lapis_set = preload("res://Resources/Parts/Part Sets/Lapis Set.tres")
@onready var bullet = preload("res://Prefabs/Bullets/bullet.tscn")


#attack management
@export var attack_list : Array[Attack]
@onready var ground_markers: Marker2D = $"Ground Markers"

@onready var pick_up_sound: AudioStreamPlayer2D = $"Pick Up Sound"
@onready var hurt_sound: AudioStreamPlayer2D = $"Hurt Sound"

#arrow pointing
@onready var arrow: Sprite2D = $Arrow


var input_direction
var shoot_direction = Vector2(1, 0)
var timers = []

#cheats
@export var invincible = false

func _ready() -> void:
	GameManager.player = self
	update_attack_timers()
	
	
func get_input():
	input_direction = Input.get_vector("left", "right", "up", "down")
	var dir = Input.get_vector("left_aim", "right_aim", "up_aim", "down_aim")
	if dir != Vector2(0, 0):
		shoot_direction = dir
	velocity = input_direction * stats.stats_dict["move_speed"]
	#if input_direction != Vector2(0, 0):
		#shoot_direction = input_direction
	var target_angle = shoot_direction.angle()
	var shortest_path = arrow.rotation + angle_difference(arrow.rotation, target_angle)
	var tween = create_tween()
	tween.tween_property(arrow, "rotation", shortest_path, 0.1)
	if velocity.x > 0:
		sprite.flip_h = false
		shadow.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true
		shadow.flip_h = true

func shoot(attack : Attack):	
	if attack.circling:
		var degrees = 0
		if attack.count == 1:
			var bullet = attack.scene.instantiate()
			bullet.start_rotation = shoot_direction.angle() + 45 * PI / 180
			add_child(bullet)
			bullet.global_position = global_position
		else:
			for i in attack.count:
				var bullet = attack.scene.instantiate()
				bullet.rotation_degrees = degrees
				degrees += 360/attack.count
				add_child(bullet)
				bullet.global_position = global_position
		pass
	elif attack.ground:
		for i in attack.count:
			var bullet = attack.scene.instantiate()
			var attack_pos = Vector2(randf_range(-ground_markers.position.x, ground_markers.position.x), randf_range(-ground_markers.position.y, ground_markers.position.y))
			bullet.global_position = to_global(attack_pos)
			get_parent().add_child(bullet)
	elif !attack.auto_aim:
		var bullet = attack.scene.instantiate()
		bullet.global_position = global_position
		bullet.damage += stats.stats_dict["damage"]
		bullet.speed += stats.stats_dict["bullet_speed"]
		bullet.direction = shoot_direction
		bullet.penetration += stats.stats_dict["penetration"]
		get_parent().add_child(bullet)
		if lapis_set.part_array[2]:
			shoot_backwards()
		
	else:
		var enemy = get_nearest_enemy()
		if enemy != null:
			var bullet = attack.scene.instantiate()
			bullet.global_position = global_position
			bullet.damage += stats.stats_dict["damage"]
			bullet.direction = (enemy.global_position - global_position).normalized()
			bullet.penetration += stats.stats_dict["penetration"]
			get_parent().add_child(bullet)

func shoot_backwards():
	var bullet2 = bullet.instantiate()
	bullet2.global_position = global_position
	bullet2.damage += stats.stats_dict["damage"]
	bullet2.speed += stats.stats_dict["bullet_speed"]
	bullet2.direction = shoot_direction * Vector2(-1, -1)
	bullet2.penetration += stats.stats_dict["penetration"]
	get_parent().add_child(bullet2)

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
	#arrow.look_at(get_global_mouse_position())
	#shoot_direction = (get_global_mouse_position() - global_position).normalized()
	health_bar.max_value = GameManager.max_health
	health_bar.value = GameManager.health
	for i in timers.size():
		timers[i] += delta
	var timer_index = 0
	for i in attack_list:
		var cooldown = i.cooldown - stats.stats_dict["cooldown"]
		cooldown = clamp(cooldown, 0.4, 100)
		if timers[timer_index] > cooldown:
			timers[timer_index] = 0
			shoot(i)
		timer_index += 1

	
func _on_pick_up_area_entered(area: Area2D) -> void:
	if area.is_in_group("point"):
		pick_up_sound.play()
		GameManager.gold_picked_up.emit(area.value)
		GameManager.gold += area.value 
		GameManager.score += area.value
		area.queue_free()
	if area.is_in_group("heart"):
		pick_up_sound.play()
		GameManager.gain_health(area.value)
		area.queue_free()
	if area.is_in_group("magnet"):
		var groups = ["point", "magnet", "heart"]
		area.queue_free()
		for i in groups:
			var pick_ups = get_tree().get_nodes_in_group(i)
			for h in pick_ups:
				h.attracted = true

func upgrade_pick_up():
	stats.stats_dict["pick_up_range"] += 0.35
	collision.scale = Vector2(stats.stats_dict["pick_up_range"], stats.stats_dict["pick_up_range"])

func update_attack_timers():
	timers.resize(attack_list.size())
	timers.fill(0.0)

func lost_health():
	modulate = Color("ff6d61")
	await get_tree().create_timer(0.15).timeout
	modulate = Color("ffffff")
