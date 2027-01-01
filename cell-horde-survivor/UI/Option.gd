extends Button

var resource 
@onready var name_label: Label = $MarginContainer/VBoxContainer/Name
@onready var desc: Label = $MarginContainer/VBoxContainer/Desc
@onready var sprite_2d: Sprite2D = $MarginContainer/VBoxContainer/Sprite2D

signal picked

func update():
	name_label.text = resource.name
	desc.text = resource.desc
	if "auto_aim" in resource:
		sprite_2d.scale = Vector2(2.5, 2.5)
	elif "stat" in resource:
		sprite_2d.scale = Vector2(0.475, 0.475)
	sprite_2d.texture = resource.sprite


func _on_pressed() -> void:
	picked.emit(resource)
