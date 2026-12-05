extends AudioStreamPlayer2D

@export var audio_length : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play()
	await get_tree().create_timer(audio_length).timeout
	queue_free()
