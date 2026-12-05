extends Button

@onready var label: Label = $Label

@export var cost : int

func _ready() -> void:
	update_text()

func update_text():
	label.text = "Cost: " + str(cost)
