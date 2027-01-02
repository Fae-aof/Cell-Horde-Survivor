extends Button

var resource 
@onready var name_label: Label = $MarginContainer/VBoxContainer/Name
@onready var desc: Label = $MarginContainer/VBoxContainer/Desc
@onready var sprite_2d: Sprite2D = $MarginContainer/VBoxContainer/Sprite2D

#cover stuff
@onready var cover: Button = $Cover
@onready var hint: Label = $Cover/Hint
var covered = true
var hints = ["I am a cytoplasm", "I am a membrane", "I am a nucleus",
			"I am a mitochondria", "I am a golgi body"]

signal picked

func _ready() -> void:
	GameManager.connect("card_revealed", check)

func update():
	name_label.text = resource.name
	desc.text = resource.desc
	if "auto_aim" in resource:
		sprite_2d.scale = Vector2(2.5, 2.5)
		cover.hide()
		covered = false
	elif "stat" in resource:
		sprite_2d.scale = Vector2(0.475, 0.475)
		hint.text = hints[resource.part_index]
		cover.show()
		covered = true
	sprite_2d.texture = resource.sprite

func _on_pressed() -> void:
	if GameManager.revealable_cards <= 0:
		picked.emit(resource)

func _on_cover_pressed() -> void:
	cover.hide()
	covered = false
	GameManager.revealable_cards -= 1
	GameManager.card_revealed.emit()

func check():
	if GameManager.revealable_cards <= 0 and covered:
		var tweenA = create_tween()
		tweenA.tween_property(self, "position", position + Vector2(0, -500), 0.2)
		covered = false
		await get_tree().create_timer(0.2).timeout
		position = position - Vector2(0, -500)
		hide()


func _on_cover_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.08, 1.08), 0.1)

func _on_cover_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.1)


func _on_mouse_entered() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.05, 1.05), 0.1)


func _on_mouse_exited() -> void:
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.1)
