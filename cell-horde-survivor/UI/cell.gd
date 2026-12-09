extends Node2D

@onready var stats = preload("res://Resources/Stats/player_stats.tres")

@onready var cytoplasm_sprite: Sprite2D = $Cytoplasm
@onready var membrane_sprite: Sprite2D = $Membrane
@onready var nucleus_sprite: Sprite2D = $Nucleus
@onready var mitochondria_sprite: Sprite2D = $Mitochondria
@onready var golgi_body_sprite: Sprite2D = $"Golgi Body"
@onready var player: CharacterBody2D = $"../../../../Player"

@onready var mitochondria_info: Button = $"../../Parts/Mitochondria Info"
@onready var membrane_info: Button = $"../../Parts/Membrane Info"
@onready var golgi_body_info: Button = $"../../Parts/Golgi Body Info"
@onready var nucleus_info: Button = $"../../Parts/Nucleus Info"
@onready var cytoplasm_info: Button = $"../../Parts/Cytoplasm Info"

var cytoplasm = null
var membrane = null
var nucleus = null
var mitochondria = null
var golgi_body = null

var parts = [cytoplasm, membrane, nucleus, mitochondria, golgi_body]
@onready var part_sprites = [cytoplasm_sprite, membrane_sprite, nucleus_sprite, mitochondria_sprite, golgi_body_sprite]
@onready var part_info = [cytoplasm_info, membrane_info, nucleus_info, mitochondria_info, golgi_body_info]

func change_part(index : int, part : Part):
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
			i.update_text()
		index += 1

func adjust_stats(part : Part):
	stats.stats_dict[part.stat] += part.modifier
