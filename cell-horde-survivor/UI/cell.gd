extends Node2D

@onready var stats = preload("res://Resources/Stats/player_stats.tres")

@onready var cytoplasm_sprite: Sprite2D = $Cytoplasm
@onready var membrane_sprite: Sprite2D = $Membrane
@onready var nucleus_sprite: Sprite2D = $Nucleus
@onready var mitochondria_sprite: Sprite2D = $Mitochondria
@onready var golgi_body_sprite: Sprite2D = $"Golgi Body"
@onready var player: CharacterBody2D = $"../../../../Player"

@onready var mitochondria_info: Button = $"../Parts/Info Boxes/Mitochondria Info"
@onready var membrane_info: Button = $"../Parts/Info Boxes/Membrane Info"
@onready var golgi_body_info: Button = $"../Parts/Info Boxes/Golgi Body Info"
@onready var nucleus_info: Button = $"../Parts/Info Boxes/Nucleus Info"
@onready var cytoplasm_info: Button = $"../Parts/Info Boxes/Cytoplasm Info"


var parts = [null, null, null, null, null]
@onready var part_sprites = [cytoplasm_sprite, membrane_sprite, nucleus_sprite, mitochondria_sprite, golgi_body_sprite]
@onready var part_info = [cytoplasm_info, membrane_info, nucleus_info, mitochondria_info, golgi_body_info]

func change_part(index : int, part : Part):
	if parts[index] != null:
		undo_parts(parts[index])
	parts[index] = part
	if part.adjusts_stats:
		adjust_stats(part)
	if part.event_based:
		GameManager.update_parts.emit(part.set_num, index)

func update_sprites():
	var index = 0
	for i in part_sprites:
		if parts[index] != null:
			print(parts[index])
			i.texture = parts[index].sprite
		index += 1
	index = 0
	for i in part_info:
		if parts[index] != null:
			i.part = parts[index].name
			i.desc = parts[index].desc
			i.style_key = parts[index].style_key
			i.update_text()
		index += 1

func adjust_stats(part : Part):
	stats.stats_dict[part.stat] += part.modifier

func undo_parts(part : Part):
	if part.adjusts_stats:
		stats.stats_dict[part.stat] -= part.modifier
