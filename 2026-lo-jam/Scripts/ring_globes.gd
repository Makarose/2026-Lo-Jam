extends StaticBody3D

@onready var globe_hit_points: Label3D = $GlobeHitPoints


var ring_globe_hit_points: int = 1
var fade_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	globe_hit_points.text = str(ring_globe_hit_points)
	$MeshInstance3D.transparency = 1.0
	fade_tween = create_tween()
	fade_tween.tween_property($MeshInstance3D, "transparency", 0.0, 20.0).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	print(get_tree().get_first_node_in_group("day_night_cycle"))
	var cycle = get_tree().get_first_node_in_group("day_night_cycle")
	if cycle:
		cycle.transition_warning.connect(fade_out)

func fade_out() -> void:
	if fade_tween:
		fade_tween.kill()
	fade_tween = create_tween()	
	fade_tween.tween_property($MeshInstance3D, "transparency", 1.0, 1.0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func lose_hp():
	ring_globe_hit_points -= 1
	globe_hit_points.text = "Hit Points: " + str(ring_globe_hit_points)
	print(ring_globe_hit_points)


func _on_area_3d_body_entered(body: Node3D) -> void:
	print("entered", body.name)
	if body.is_in_group("night_enemy"):
		var sfx := AudioStreamPlayer3D.new()
		sfx.stream = preload("res://Assets/SFX/Combat and Gore/punch_2.wav")
		get_tree().current_scene.add_child(sfx)
		sfx.global_position = global_position
		sfx.finished.connect(sfx.queue_free)
		sfx.volume_db = -10.0
		sfx.play()
		body.bounce(global_position)
		lose_hp()
	if ring_globe_hit_points <= 0:
		queue_free()
