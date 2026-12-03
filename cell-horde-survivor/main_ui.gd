extends CanvasLayer

@onready var label: Label = $Label
@onready var lose_panel: Panel = $"Lose Panel"
@onready var score_label: Label = $"Score label"

func _ready() -> void:
	lose_panel.hide()
	update_text()
	
func _process(delta: float) -> void:
	update_text()
	if GameManager.health <= 0:
		lose_panel.show()
		get_tree().paused = true

func update_text():
	score_label.text = "Score: " + str(GameManager.score)
	label.text = "Health: " + str(GameManager.health)


func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	GameManager.restart()
	get_tree().reload_current_scene()

	
