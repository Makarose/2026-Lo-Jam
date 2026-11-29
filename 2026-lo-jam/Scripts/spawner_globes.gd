extends Node3D

@export var globe_count: int = 5
@export var packed_scene: PackedScene

func _ready() -> void:
	print("spawning")
	for i in range(globe_count):
		var ball = packed_scene.instantiate()
		ball.position = Vector3(randf_range(-100, 100), 0, randf_range(-100, 100))
		add_child(ball)
