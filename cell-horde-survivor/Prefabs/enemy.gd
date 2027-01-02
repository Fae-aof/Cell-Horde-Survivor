extends Area2D

@onready var hit_sound = preload("res://Audio/hit_sound.tscn")

@onready var sprite: Sprite2D = $Sprite2D
@onready var shadow: Sprite2D = $Shadow
@onready var point_scene = preload("res://Prefabs/point.tscn")
@onready var heart_scene = preload("res://Prefabs/heart.tscn")
@onready var magnet_scene = preload("res://Prefabs/magnet.tscn")

@export var health = 2
@export var value = 1

@export var speed = 120
var normal_speed = speed
var player
var player_pos

var attacking = false
@export var attack_damage = 2
@export var attack_cooldown = 1.2
var timer

var poisoned = false

func _ready() -> void:
	player = get_tree().get_nodes_in_group("player")
	player = player[0]
	player_pos = player.global_position
	sprite.z_index = 3
	shadow.z_index = 1
	
func _process(delta: float) -> void:
	if !attacking:
		player_pos = player.global_position
		var target_pos = (player_pos - global_position).normalized()
		global_position += target_pos * speed * delta
	
		if target_pos.x > 0:
			sprite.flip_h = false
			shadow.flip_h = false
		elif target_pos.x < 0:
			sprite.flip_h = true
			shadow.flip_h = true

	#Attacking
	else:
		timer += delta
		if timer > attack_cooldown:
			attack()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		attacking = true
		attack()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		attacking = false

func attack():
	player.hurt_sound.play()
	GameManager.lose_health(attack_damage)
	timer = 0
	
func take_damage(damage : float):
	var hit_play = hit_sound.instantiate()
	get_parent().add_child(hit_play)
	health -= damage
	if health <= 0:
		call_deferred("die")
		physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
		var tweenA = create_tween()
		tweenA.tween_property(sprite, "scale", Vector2(1.25, 1.25), 0.1)
		var tweenB = create_tween()
		tweenB.tween_property(sprite, "modulate:a", 0.2, 0.1)
		await get_tree().create_timer(0.1).timeout
		queue_free()
	elif !poisoned:
		colour_flash("ff6d61")

func die():
	var point = point_scene.instantiate()
	point.value = value
	get_parent().add_child(point)
	point.global_position = global_position
	GameManager.heart_drop += 1
	GameManager.magnet_drop += 1
	if GameManager.heart_drop >= 40:
		var heart = heart_scene.instantiate()
		get_parent().add_child(heart)
		heart.global_position = global_position
		GameManager.heart_drop = 0
	if GameManager.magnet_drop >= 60:
		var magnet = magnet_scene.instantiate()
		get_parent().add_child(magnet)
		magnet.global_position = global_position
		GameManager.magnet_drop = 0

func poison(time : float):
	await get_tree().create_timer(time).timeout
	if poisoned:
		take_damage(0.5)
		colour_flash("00f100")
		poison(time)

func colour_flash(colour : String):
	var og_colour = modulate.to_html()
	modulate = Color(colour)
	await get_tree().create_timer(0.15).timeout
	modulate = Color(og_colour)
