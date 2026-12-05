extends StaticBody3D

@onready var globe_hit_points: Label3D = $GlobeHitPoints

var ring_globe_hit_points: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	globe_hit_points.text = str(ring_globe_hit_points)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func lose_hp():
	ring_globe_hit_points -= 1
	globe_hit_points.text = "Hit Points: " + str(ring_globe_hit_points)
	print(ring_globe_hit_points)


func _on_area_3d_body_entered(body: Node3D) -> void:
	print("entered", body.name)
	if body.name == "Night Enemy" or body.is_in_group("night_enemy"):
		body.bounce(global_position)
		lose_hp()
	if ring_globe_hit_points <= 0:
		queue_free()
