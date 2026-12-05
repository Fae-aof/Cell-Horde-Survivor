extends CanvasLayer

@onready var player: CharacterBody2D = $"../Player"

func _ready() -> void:
	GameManager.connect("level_up", show)

func _on_damage_pressed() -> void:
	player.damage += 1
	continue_game()

func _on_attack_speed_pressed() -> void:
	player.attack_speed -= 0.2
	continue_game()

func _on_speed_pressed() -> void:
	player.move_speed += 100
	continue_game()

func _on_pick_up_pressed() -> void:
	player.upgrade_pick_up()
	continue_game()

func continue_game():
	get_tree().paused = false
	GameManager.score = 0
	var increment = round(GameManager.score_milestone * 0.25)
	if increment <= 5:
		GameManager.score_milestone += 3
	GameManager.score_milestone += increment
	hide()
