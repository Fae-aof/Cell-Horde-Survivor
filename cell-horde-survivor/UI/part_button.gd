extends Button

@onready var part_label: Label = $"MarginContainer/VBoxContainer/Part Label"
@onready var description_label: Label = $"MarginContainer/VBoxContainer/Description Label"

@export var part : String
@export var desc : String

func _ready() -> void:
	part_label.text = part
	description_label.text = desc

func update_text():
	part_label.text = part
	description_label.text = desc
