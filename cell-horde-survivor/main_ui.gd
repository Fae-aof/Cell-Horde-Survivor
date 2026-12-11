extends CanvasLayer

@onready var label: Label = $Label
@onready var lose_panel: Panel = $"Lose Panel"
@onready var pause_panel: Panel = $"Pause Panel"
@onready var score_label: Label = $"Score label"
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
		get_tree().paused = true

func update_text():
	score_label.text = "Gold: " + str(roundi(GameManager.gold))
	label.text = "Health: " + str(roundi(GameManager.health))
	#score_bar.max_value = GameManager.score_milestone
	#score_bar.value = GameManager.score
	

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	GameManager.restart()
	get_tree().reload_current_scene()

func _on_pause_pressed() -> void:
	pause_panel.show()
	get_tree().paused = true
	
func _on_continue_button_pressed() -> void:
	get_tree().paused = false
	pause_panel.hide()

func _on_upgrade_button_pressed() -> void:
	GameManager.emit_signal("level_up")
	get_tree().paused = true
