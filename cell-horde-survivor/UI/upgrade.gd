extends CanvasLayer

@onready var upgrade_sound: AudioStreamPlayer2D = $"Upgrade Sound"

@onready var aiming_bullet_res = preload("res://Resources/Attacks/aiming_bullet.tres")

@onready var player: CharacterBody2D = $"../Player"

@export var speed_cost = 7
@export var damage_cost = 10
@export var attack_speed_cost = 5
@export var pick_up_cost = 8

@onready var gold: Label = $MarginContainer/Panel/Gold

var button

func _ready() -> void:
	GameManager.connect("level_up", show)
	GameManager.connect("level_up", update_gold)

func update_gold():
	upgrade_sound.play()
	gold.text = "Gold: " + str(GameManager.gold)
	
func _on_speed_pressed() -> void:
	if can_buy():
		player.move_speed += 100
		increase_cost()
	
	
func _on_damage_pressed() -> void:
	if can_buy():
		player.damage_modifier += 1
		increase_cost()

func _on_attack_speed_pressed() -> void:
	if can_buy():
		player.cooldown_modifier += 0.2
		increase_cost()

func _on_pick_up_pressed() -> void:
	if can_buy():
		player.upgrade_pick_up()
		increase_cost()

func continue_game():
	get_tree().paused = false
	var increment = round(GameManager.score_milestone * 0.25)
	GameManager.score = 0
	if increment <= 5:
		GameManager.score_milestone += 3
	GameManager.score_milestone += increment
	hide()

func can_buy():
	button = get_viewport().gui_get_focus_owner()
	if GameManager.gold >= button.cost:
		GameManager.gold -= button.cost
		return true
	else:
		return false

func increase_cost():
	update_gold()
	button.cost += 0.2 * button.cost
	print(button.cost)
	button.update_text()
	


func _on_continue_pressed() -> void:
	continue_game()


func _on_bullet_speed_pressed() -> void:
	if can_buy():
		player.bullet_speed_modifier += 100
		increase_cost()


func _on_new_attack_pressed() -> void:
	if can_buy():
		player.attack_list.append(aiming_bullet_res)
		player.update_attack_timers()
		increase_cost()
