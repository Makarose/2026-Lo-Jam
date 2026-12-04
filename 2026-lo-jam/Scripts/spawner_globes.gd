extends Node3D

@export var globe_count: int = 5
@export var packed_scene: PackedScene
@export var spawn_radius: float = 50.0
@export var day_night_cycle: Node

func _ready() -> void:
	day_night_cycle.night_changed.connect(_on_night_changed)
	spawn_globes()

func _on_night_changed(night: bool):
	if night:
		for globe in get_tree().get_nodes_in_group("globes"):
			globe.queue_free()
	else:
		spawn_globes()

func spawn_globes():
	print("spawning")
	for i in range(globe_count):
		var ball = packed_scene.instantiate()
		var angle := randf() * TAU
		var dist: float = sqrt(randf()) * spawn_radius
		ball.position = Vector3(cos(angle) * dist, 0, sin(angle) * dist)
		add_child(ball)
