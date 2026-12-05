extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MeshInstance3D.transparency = 1.0
	var tween := create_tween()
	tween.tween_property($MeshInstance3D, "transparency", 0.0, 20.0).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player" or body.is_in_group("player"):
		body.add_globe()
		queue_free()
		
	if body.name == "day_enemy" or body.is_in_group("day_enemy"):
		queue_free()
