extends CanvasLayer

@onready var label: Label = $Label
@onready var lose_panel: Panel = $"Lose Panel"
@onready var score_label: Label = $"Score label"
@onready var score_bar: ProgressBar = $"Score Bar"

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
	score_label.text = "Score: " + str(GameManager.score)
	label.text = "Health: " + str(GameManager.health)
	score_bar.max_value = GameManager.score_milestone
	score_bar.value = GameManager.score
	

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	GameManager.restart()
	get_tree().reload_current_scene()

	
