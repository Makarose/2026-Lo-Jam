extends Node3D

@export var globe_count: int = 5
@export var packed_scene: PackedScene
@export var spawn_radius: float = 50.0

func _ready() -> void:
	print("spawning")
	for i in range(globe_count):
		var ball = packed_scene.instantiate()
		var angle := randf() * TAU
		var dist: float = sqrt(randf()) * spawn_radius
		ball.position = Vector3(cos(angle) * dist, 0, sin(angle) * dist)
		add_child(ball)
