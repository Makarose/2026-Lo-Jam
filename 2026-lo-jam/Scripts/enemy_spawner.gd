extends Node


@export var packed_scene: PackedScene

func _ready() -> void:
	print("enemy spawning")
	var enemy = packed_scene.instantiate()
	enemy.position = Vector3(randf_range(-100, 100), 0, randf_range(-100, 100))
	add_child(enemy)
