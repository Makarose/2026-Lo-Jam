extends CharacterBody3D



const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	var all_items: Array[Node] = get_tree().get_nodes_in_group("globes")
	var closest_globe = null
	var shortest_distance = INF

	for item in all_items:
		print("Found item: ", item.name)
		
	for item in all_items:
		var d = global_position.distance_to(item.global_position)
		if d < shortest_distance:
			shortest_distance = d
			closest_globe = item
	
	print("Closest: ", closest_globe.name)


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
