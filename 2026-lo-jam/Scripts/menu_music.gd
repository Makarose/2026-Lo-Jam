extends Node

var player := AudioStreamPlayer.new()

func _ready() -> void:
	player.stream = preload("res://Assets/Music/Week 29 - Heart-Shaped CANDY.ogg")
	player.volume_db = -25.0
	add_child(player)

func start() -> void:
	if not player.playing:
		player.play()

func stop() -> void:
	player.stop()
