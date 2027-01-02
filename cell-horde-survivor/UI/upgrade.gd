extends CanvasLayer

@onready var upgrade_sound: AudioStreamPlayer2D = $"Upgrade Sound"

@onready var player: CharacterBody2D = $"../Player"

@onready var gold: Label = $"Container/Main Elements/Gold"
@onready var upgrades: Control = $"Container/Main Elements/Upgrades"
@onready var parts: Control = $"Container/Main Elements/Parts"
@onready var attacks: Control = $"Container/Main Elements/Attacks"
@onready var upgrade_button_parent: Node2D = $"Container/Main Elements/Upgrades/Upgrade Button Parent"
@onready var panel_label: Label = $"Container/Main Elements/Panel Label"
@onready var attack_boxes: Control = $"Container/Main Elements/Attacks/Attack Boxes"
@onready var continue_button: Button = $"Container/Main Elements/Continue"


@onready var panels = [attacks, upgrades, parts]
var panel_names = ["Attacks", "Upgrades", "Parts", ]
var current_panel = 1

var button

@onready var new_attack: Panel = $"Container/Main Elements/Attacks/New Attack"
@onready var new_part: Panel = $"Container/Main Elements/Parts/New Part"
@onready var pass_button: Button = $Container/Choices/Pass
@onready var choices: Panel = $Container/Choices
@export var attack_options : Array[Attack]
@export var part_options : Array[Part]
@onready var choice_1: Button = $Container/Choices/HBoxContainer/Choice1
@onready var choice_2: Button = $Container/Choices/HBoxContainer/Choice2
@onready var choice_3: Button = $Container/Choices/HBoxContainer/Choice3
@onready var choice_prompt: Label = $"Container/Choices/Choice Prompt"
var choice_buttons = []
var options_array = []
var buying_which = 0

@onready var cell: Node2D = $"Container/Main Elements/Cell"

#stats
@onready var stats = preload("res://Resources/Stats/player_stats.tres")


func _ready() -> void:
	choice_buttons = [choice_1, choice_2, choice_3]
	GameManager.connect("level_up", show)
	GameManager.connect("level_up", update_gold)
	for i in upgrade_button_parent.get_children():
		i.connect("upgrade_signal", upgrade_pressed)
	new_attack.connect("upgrade_signal", buy_attack)
	new_part.connect("upgrade_signal", buy_part)
	choice_1.connect("picked", choice_picked)
	choice_2.connect("picked", choice_picked)
	choice_3.connect("picked", choice_picked)
	GameManager.connect("card_revealed", update_choice_prompt)
	change_panel()
	
func update_gold():
	upgrade_sound.play()
	gold.text = "Gold: " + str(GameManager.gold)
	var upgrade_buttons = upgrade_button_parent.get_children()
	for i in upgrade_buttons:
		i.check()
	new_attack.check()
	new_part.check()

func upgrade_pressed(upgrade : String, panel : Panel):
	if can_buy(panel):
		if upgrade == "speed":
			stats.stats_dict["move_speed"] += 100
		elif upgrade == "damage":
			stats.stats_dict["damage"] += 1
		elif upgrade == "cooldown":
			stats.stats_dict["cooldown"] += 0.1
		elif upgrade == "health":
			GameManager.max_health += 2
			GameManager.health += 2
		elif upgrade == "pick up":
			player.upgrade_pick_up()
		increase_cost(panel)

func continue_game():
	get_tree().paused = false
	#var increment = round(GameManager.score_milestone * 0.25)
	#GameManager.score = 0
	#if increment <= 5:
		#GameManager.score_milestone += 3
	#GameManager.score_milestone += increment
	hide()

func can_buy(selection : Panel):
	if selection.maxed:
		return false
	elif GameManager.gold >= selection.cost:
		GameManager.gold -= selection.cost
		return true
	else:
		return false

func increase_cost(selection : Panel):
	update_gold()
	selection.increase_cost()

func _on_continue_pressed() -> void:
	continue_game()


func _on_right_pressed() -> void:
	current_panel += 1
	if current_panel >= panels.size():
		current_panel = 0
	change_panel()

func _on_left_pressed() -> void:
	if current_panel <= 0:
		current_panel = panels.size()
	current_panel -= 1
	change_panel()
	
func change_panel():
	for i in panels:
		i.hide()
	panels[current_panel].show()
	panel_label.text = panel_names[current_panel]

func buy_attack(upgrade : String, panel : Panel) -> void:
	if can_buy(panel):
		buying(attack_options)
		increase_cost(panel)
	
func buy_part(upgrade : String, panel : Panel) -> void:
	if can_buy(panel):
		buying(part_options)
		update_gold()

func buying(options : Array):
	continue_button.hide()
	if options == attack_options:
		pass_button.hide()
		buying_which = 1
	else:
		pass_button.show()
		buying_which = 2
	options.shuffle()
	options_array = []
	var num_of_choices = 0
	choices.show()
	for i in choice_buttons:
		i.hide()
	if buying_which == 1:
		num_of_choices = min(options.size(), 2)
		for i in num_of_choices:
			if i < 3:
				var button = choice_buttons[i]
				button.show()
				options_array.append(options.pop_front())
				button.resource = options_array[i]
				button.update()
		GameManager.revealable_cards = 0
		update_choice_prompt()
	else:
		num_of_choices = min(options.size(), 3)
		for i in num_of_choices:
			if i < 3:
				var button = choice_buttons[i]
				button.show()
				options_array.append(options.pop_front())
				button.resource = options_array[i]
				button.update()
		GameManager.revealable_cards = max(1, num_of_choices - 1)
		update_choice_prompt()

func update_choice_prompt():
	if GameManager.revealable_cards > 0:
		choice_prompt.text = "Reveal " + str(GameManager.revealable_cards) + " Card(s)"
	else:
		choice_prompt.text = "Pick a Card"

func choice_picked(resource : Resource):
	continue_button.show()
	if buying_which == 1:
		player.attack_list.append(resource)
		options_array.erase(resource)
		update_attack_boxes()
		attack_options.append_array(options_array)
		player.update_attack_timers()
		choices.hide()
		if attack_options.size() == 0:
			new_attack.maxed_out()
	else: 
		cell.change_part(resource.part_index, resource)
		cell.update_sprites()
		options_array.erase(resource)
		part_options.append_array(options_array)
		choices.hide()
		if part_options.size() == 0:
			new_part.maxed_out()

#func _on_choice_1_pressed() -> void:
	#continue_button.show()
	#if buying_which == 1:
		#player.attack_list.append(option1)
		#update_attack_boxes()
		#if choice_2.visible:
			#attack_options.append(option2)
		#player.update_attack_timers()
		#choices.hide()
		#if attack_options.size() == 0:
			#new_attack.maxed_out()
	#else: 
		#cell.change_part(option1.part_index, option1)
		#cell.update_sprites()
		#if choice_2.visible:
			#part_options.append(option2)
		#choices.hide()
		#if part_options.size() == 0:
			#new_part.maxed_out()
#
#func _on_choice_2_pressed() -> void:
	#continue_button.show()
	#if buying_which == 1:
		#player.attack_list.append(option2)
		#update_attack_boxes()
		#attack_options.append(option1)
		#player.update_attack_timers()
		#choices.hide()
		#if attack_options.size() == 0:
			#new_attack.maxed_out()
	#else: 
		#cell.change_part(option2.part_index, option2)
		#cell.update_sprites()
		#part_options.append(option1)
		#choices.hide()
		#if part_options.size() == 0:
			#new_part.maxed_out()

func update_attack_boxes():
	var boxes = attack_boxes.get_children()
	var index = 0
	for i in player.attack_list:
		var box = boxes[index]
		box.part = i.name
		box.desc = i.desc
		box.sprite = i.sprite
		box.update_text()
		box.disabled = false
		index += 1

func _on_pass_pressed() -> void:
	continue_button.show()
	if buying_which == 1:
		attack_options.append_array(options_array)
		var refund = new_attack.cost/2
		GameManager.gold += floori(refund)
		update_gold()
		choices.hide()
	else: 
		part_options.append_array(options_array)
		var refund = new_part.cost/2
		GameManager.gold += floori(refund)
		update_gold()
		choices.hide()
