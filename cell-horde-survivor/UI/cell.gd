extends Node2D

@onready var cytoplasm_sprite: Sprite2D = $Cytoplasm
@onready var membrane_sprite: Sprite2D = $Membrane
@onready var nucleus_sprite: Sprite2D = $Nucleus
@onready var mitochondria_sprite: Sprite2D = $Mitochondria
@onready var golgi_body_sprite: Sprite2D = $"Golgi Body"
@onready var player: CharacterBody2D = $"../../../../Player"

var cytoplasm = null
var membrane = null
var nucleus = null
var mitochondria = null
var golgi_body = null

var parts = [cytoplasm, membrane, nucleus, mitochondria, golgi_body]
@onready var part_sprites = [cytoplasm_sprite, membrane_sprite, nucleus_sprite, mitochondria_sprite, golgi_body_sprite]


func change_part(index : int, part : Part):
	parts[index] = part
	adjust_stats(part)

func update_sprites():
	var index = 0
	for i in part_sprites:
		if parts[index] != null:
			print(parts[index])
			i.texture = parts[index].sprite
		index += 1

func adjust_stats(part : Part):
	var stat_index = part.stat
	var new_value = player.stats[stat_index] + part.modifier
	player.stats[stat_index] = new_value
