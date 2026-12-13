extends CanvasLayer

@onready var lose_panel: Panel = $"Lose Panel"
@onready var pause_panel: Panel = $"Pause Panel"
@onready var gold_label: Label = $"Gold label"
@onready var score_label: Label = $"Score label"
@onready var wave_label: Label = $"Wave label"
@onready var score_bar: ProgressBar = $"Score Bar"

@onready var upgrade: CanvasLayer = $"../Upgrade"

func _ready() -> void:
	lose_panel.hide()
	update_text()
	GameManager.connect("level_up", update_text)
	
func _process(delta: float) -> void:
	update_text()
	if GameManager.health <= 0:
		lose_panel.show()
		GameManager.update_highest_wave()
		get_tree().paused = true

func update_text():
	gold_label.text = "Gold: " + str(roundi(GameManager.gold))
	score_label.text = "Score: " + str(roundi(GameManager.score))
	#score_bar.max_value = GameManager.score_milestone
	#score_bar.value = GameManager.score
	
func update_wave(wave_num : int):
	if wave_num == -1:
		wave_label.text = "Endless Mode"
	else:
		wave_label.text = "Wave: " + str(wave_num)

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	GameManager.restart()
	get_tree().change_scene_to_file("res://Start Menu.tscn")

func _on_pause_pressed() -> void:
	pause_panel.show()
	get_tree().paused = true
	
func _on_continue_button_pressed() -> void:
	get_tree().paused = false
	pause_panel.hide()

func _on_upgrade_button_pressed() -> void:
	GameManager.emit_signal("level_up")
	get_tree().paused = true
