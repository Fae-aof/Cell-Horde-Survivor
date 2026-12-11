extends Button

@onready var part_label: Label = $"MarginContainer/VBoxContainer/Part Label"
@onready var description_label: Label = $"MarginContainer/VBoxContainer/Description Label"

@export var part : String
@export var desc : String
@export var sprite : Texture

func _ready() -> void:
	update_text()

func update_text():
	part_label.text = part
	description_label.text = desc
	get_node("Sprite").texture = sprite
	get_node("Sprite").show()
