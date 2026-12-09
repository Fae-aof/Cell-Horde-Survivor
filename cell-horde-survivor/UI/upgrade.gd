extends CanvasLayer

@onready var upgrade_sound: AudioStreamPlayer2D = $"Upgrade Sound"

@onready var aiming_bullet_res = preload("res://Resources/Attacks/aiming_bullet.tres")

@onready var player: CharacterBody2D = $"../Player"

@export var speed_cost = 7
@export var damage_cost = 10
@export var attack_speed_cost = 5
@export var pick_up_cost = 8

@onready var gold1: Label = $Container/Upgrades/Gold1
@onready var gold2: Label = $Container/Parts/Gold2
@onready var upgrades_panel: Panel = $Container/Upgrades
@onready var parts_panel: Panel = $Container/Parts
@onready var upgrade_button_parent: Node2D = $"Container/Upgrades/Upgrade Button Parent"

var button

@onready var new_attack: Button = $"Container/Upgrades/Upgrade Button Parent/New Attack"
@onready var new_part: Button = $"Container/Parts/New Part"
@onready var choices: Panel = $Container/Choices
@export var attack_options : Array[Attack]
@export var part_options : Array[Part]
@onready var choice_1: Button = $Container/Choices/Choice1
@onready var choice_2: Button = $Container/Choices/Choice2
var option1
var option2
var buying_which = 0

@onready var cell: Node2D = $Container/Parts/Cell

#stats
@onready var stats = preload("res://Resources/Stats/player_stats.tres")


func _ready() -> void:
	GameManager.connect("level_up", show)
	GameManager.connect("level_up", update_gold)

func update_gold():
	upgrade_sound.play()
	gold1.text = "Gold: " + str(GameManager.gold)
	gold2.text = "Gold: " + str(GameManager.gold)
	var upgrade_buttons = upgrade_button_parent.get_children()
	for i in upgrade_buttons:
		i.check()
	
func _on_speed_pressed() -> void:
	if can_buy():
		stats.stats_dict["move_speed"] += 100
		increase_cost()
	
func _on_damage_pressed() -> void:
	if can_buy():
		stats.stats_dict["damage"] += 1
		increase_cost()

func _on_attack_speed_pressed() -> void:
	if can_buy():
		stats.stats_dict["cooldown"] += 0.1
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
	if button.maxed:
		return false
	elif GameManager.gold >= button.cost:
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
		GameManager.max_health += 2
		GameManager.health += 2
		increase_cost()


func _on_right_pressed() -> void:
	upgrades_panel.hide()
	parts_panel.show()


func _on_left_pressed() -> void:
	upgrades_panel.show()
	parts_panel.hide()

func _on_new_attack_pressed() -> void:
	if can_buy():
		buying(attack_options)
		increase_cost()
	
func _on_new_part_pressed() -> void:
	if can_buy():
		buying(part_options)
		increase_cost()

func buying(options : Array):
	if options == attack_options:
		buying_which = 1
	else:
		buying_which = 2
	if options.size() > 1:
		choices.show()
		options.shuffle()
		option1 = options.pop_front()
		option2 = options.pop_front()
		choice_1.resource = option1
		choice_2.resource = option2
		choice_1.update()
		choice_2.update()
	else:
		choices.show()
		choice_2.hide()
		option1 = options.pop_front()
		choice_1.resource = option1
		choice_1.update()

func _on_choice_1_pressed() -> void:
	if buying_which == 1:
		player.attack_list.append(option1)
		if choice_2.visible:
			attack_options.append(option2)
		player.update_attack_timers()
		choices.hide()
		if attack_options.size() == 0:
			new_attack.maxed_out()
	else: 
		cell.change_part(option1.part_index, option1)
		cell.update_sprites()
		if choice_2.visible:
			part_options.append(option2)
		choices.hide()
		if part_options.size() == 0:
			new_part.maxed_out()

func _on_choice_2_pressed() -> void:
	if buying_which == 1:
		player.attack_list.append(option2)
		attack_options.append(option1)
		player.update_attack_timers()
		choices.hide()
		if attack_options.size() == 0:
			new_attack.maxed_out()
	else: 
		cell.change_part(option2.part_index, option2)
		cell.update_sprites()
		part_options.append(option1)
		choices.hide()
		if part_options.size() == 0:
			new_part.maxed_out()
