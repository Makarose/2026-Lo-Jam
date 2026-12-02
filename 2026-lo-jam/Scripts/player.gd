extends CharacterBody3D

@onready var globe_count_label = $GlobeCount/GlobeCount
@onready var lives_count_label: Label = $LivesCount/LivesCount

@export var globe_scene: PackedScene
@export var _rotation_speed: float = TAU * 2

@export var SPEED = 5.0
const JUMP_VELOCITY = 4.5

var globe_count: int = 0
var max_globes_in_ring: int = 20
var ring_radius: int = 3

var lives_count: int = 3

var can_move: bool = true


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
	# Puts collected globes in a ring around player
	if Input.is_action_just_pressed("drop_globes"):
		var globes_in_ring: int = min(globe_count, max_globes_in_ring)
		
		for i in range(globes_in_ring):
			var new_globe = globe_scene.instantiate()
			var globe_angle = TAU / globes_in_ring * i
			get_tree().current_scene.add_child(new_globe)
			new_globe.global_position = global_position + Vector3(cos(globe_angle) * ring_radius, -1, sin(globe_angle) * ring_radius)
			
			print("Globes Dropped!")
			print(globes_in_ring)
			print(new_globe)
			print(globe_angle)
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if can_move:
	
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
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()
	
#add globe count plus 1
func add_globe():
	globe_count += 1
	globe_count_label.text = "Globes: " + str(globe_count)
		
func lose_life():
	lives_count -= 1
	lives_count_label.text = "Lives: " + str(lives_count)
	print(lives_count)
