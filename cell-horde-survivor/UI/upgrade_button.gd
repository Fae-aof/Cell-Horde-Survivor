extends Panel

@onready var part_label: Label = $"MarginContainer/VBoxContainer/Part Label"
@onready var stat_label: Label = $"MarginContainer/VBoxContainer/Stat Label"
@onready var cost_label: Label = $"MarginContainer/VBoxContainer/Cost Label"

@export var cost : int
@export var part : String
@export var stat : String

@export var maxed = false

@export var signal_var : String

signal upgrade_signal

func _ready() -> void:
	part_label.text = part
	stat_label.text = stat
	update_text()

func update_text():
	cost_label.text = "Cost: " + str(cost)

func check():
	if GameManager.gold >= cost:
		modulate = Color("ffffffff")
	else:
		modulate = Color("a9a9a991")

func maxed_out():
	maxed = true
	cost_label.text = "MAXED OUT"


func _on_button_pressed() -> void:
	upgrade_signal.emit(signal_var, self)
