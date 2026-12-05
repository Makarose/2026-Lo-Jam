extends CharacterBody3D

@export var speed = 5.0
@export var bounce_speed: float = 12.0
@export var bounce_duration: float = 0.5

var bounce_time: float = 0.0
var bounce_dir: Vector3 = Vector3.ZERO


func bounce(from_pos: Vector3) -> void:
	bounce_dir = global_position - from_pos
	bounce_dir.y = 0
	bounce_dir = bounce_dir.normalized()
	bounce_time = bounce_duration

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


	var player  = get_tree().get_first_node_in_group("player")
	
	if bounce_time > 0.0:
		bounce_time -= delta
		velocity.x = bounce_dir.x * bounce_speed
		velocity.z = bounce_dir.z * bounce_speed
	elif is_instance_valid(player):
		#chase player
		var offset = player.global_position - global_position
		var direction = (Vector3(offset.x, 0, offset.z)).normalized()
		var target_pos = Vector3(player.global_position.x, global_position.y, player.global_position.z)
		if direction:
			look_at(target_pos, Vector3.UP, true)
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()


	for i in get_slide_collision_count():
		var hit = get_slide_collision(i).get_collider()
		if hit.is_in_group("player"):
			hit.lose_life()
