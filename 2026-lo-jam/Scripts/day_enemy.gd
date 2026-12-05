extends CharacterBody3D

@export var speed = 5.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

#finds all globes and which one is closest to enemy	
	var all_items: Array[Node] = get_tree().get_nodes_in_group("globes")
	var closest_globe = null
	var shortest_distance = INF

	for item in all_items:
		var d = global_position.distance_to(item.global_position)
		if d < shortest_distance:
			shortest_distance = d
			closest_globe = item


	#chase closest globe or stop if no globes
	if is_instance_valid(closest_globe):
		var offset = closest_globe.global_position - global_position
		var direction = (Vector3(offset.x, 0, offset.z)).normalized()
		var target_pos = Vector3(closest_globe.global_position.x, global_position.y, closest_globe.global_position.z)
		if direction:
			look_at(target_pos, Vector3.UP, true)
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
