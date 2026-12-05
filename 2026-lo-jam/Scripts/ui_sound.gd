extends Node

var player := AudioStreamPlayer.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.stream = preload("res://Assets/SFX/UI/select_1.wav")
	add_child(player)
	
	
func click() -> void:
	player.play()
