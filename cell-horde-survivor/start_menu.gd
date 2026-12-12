extends CanvasLayer

var checkpoint_wave

@onready var highest_wave_label: Label = $"Highest wave"
@onready var continue_game: Button = $"Continue Game"
@onready var start_game: Button = $"Start Game"

func _ready() -> void:
	update_text()

func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")

func _on_continue_game_pressed() -> void:
	GameManager.wave = checkpoint_wave
	get_tree().change_scene_to_file("res://game.tscn")

func update_text():
	checkpoint_wave = max(GameManager.highest_wave - 4, 0)
	highest_wave_label.text = "Highest Wave: " + str(GameManager.highest_wave)
	if checkpoint_wave != 0:
		start_game.show()
		continue_game.text = "Continue from Wave " + str(checkpoint_wave)
	
