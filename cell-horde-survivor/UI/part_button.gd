extends Button

@onready var part_label: Label = $"MarginContainer/VBoxContainer/Part Label"
@onready var description_label: Label = $"MarginContainer/VBoxContainer/Description Label"

@export var part : String
@export var desc : String
@export var style_key : String

@export var stylebox_dict : Dictionary[String, StyleBox]


func _ready() -> void:
	update_text()

func update_text():
	part_label.text = part
	description_label.text = desc
	add_theme_stylebox_override("normal", stylebox_dict[style_key])
