extends Button

var resource 
@onready var name_label: Label = $MarginContainer/VBoxContainer/Name
@onready var desc: Label = $MarginContainer/VBoxContainer/Desc

func update():
	name_label.text = resource.name
	desc.text = resource.desc
	
