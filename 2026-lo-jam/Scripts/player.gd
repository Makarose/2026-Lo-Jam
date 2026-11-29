extends CharacterBody3D

@onready var globe_count_label = $GlobeCount/GlobeCount

@export var _rotation_speed: float = TAU * 2

@export var SPEED = 5.0
const JUMP_VELOCITY = 4.5

var globe_count: int = 0 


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
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		$Pivot.rotation.y = rotate_toward(
			$Pivot.rotation.y,
			Vector2(direction.x, -direction.z).angle() + PI / 2,
			_rotation_speed * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)


	move_and_slide()
	
#add globe count plus 1
func add_globe():
	globe_count += 1
	globe_count_label.text = "Globes: " + str(globe_count)
