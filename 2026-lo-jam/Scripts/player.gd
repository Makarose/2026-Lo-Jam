extends CharacterBody3D


@onready var globe_count_label: Label = $MarginContainer/HBoxContainer/GlobeCount
@onready var lives_count_label: Label = $MarginContainer/HBoxContainer/LivesCount
@onready var nights_survived_label: Label = $MarginContainer/HBoxContainer/NightsSurvived
@onready var globe_pick_up: AudioStreamPlayer = $GlobePickUp
@onready var lose_life_sound: AudioStreamPlayer3D = $LoseLifeSound
@onready var lives_bubble: MeshInstance3D = $LivesBubble


@export var globe_scene: PackedScene
@export var _rotation_speed: float = TAU * 2

@export var SPEED = 5.0
const JUMP_VELOCITY = 4.5

var globe_count: int = 0
@export var max_globes_in_ring: int = 10
@export var ring_radius: int = 3
@export var day_night_cycle: Node
@export var lives_count: int = 3:
	set(value):
		lives_count = value
		if lives_count_label:
			lives_count_label.text = "Night Shields: " + str(lives_count)
			

var lost_life_tonight: bool = false
var ring_active: bool = true

var can_move: bool = true

func _ready() -> void:
	lives_bubble.visible = false
	GameState.nights_survived = 0
	lives_count_label.text = "Night Shields: " + str(lives_count)
	day_night_cycle.night_changed.connect(_on_night_changed)
	
	
func _on_night_changed(night: bool) -> void:
	if night:
		lost_life_tonight = false
		spawn_ring()
	else:
		ring_active = false
		lives_bubble.visible = false
		GameState.nights_survived += 1
		nights_survived_label.text = "Nights Survived: " + str(GameState.nights_survived)


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	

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
	
# Puts collected globes in a ring around player
func spawn_ring():
	ring_active = true
	lives_bubble.visible = true
	var globes_in_ring: int = min(globe_count, max_globes_in_ring)
	
	for i in range(globes_in_ring):
		spawn_globe(TAU / globes_in_ring * i)
	
	globe_count -= globes_in_ring
	globe_count_label.text = "Globes: " + str(globe_count)

	
func spawn_globe(angle: float) -> void:
	var new_globe = globe_scene.instantiate()
	get_tree().current_scene.add_child(new_globe)
	new_globe.add_to_group("ring globes")
	new_globe.global_position = global_position + Vector3(cos(angle) * ring_radius, -1, sin(angle) * ring_radius)
	new_globe.tree_exiting.connect(_on_ring_globe_exiting.bind(angle))
	print("angle: ", angle, " pos: ", new_globe.global_position)
	

func _on_ring_globe_exiting(angle: float) -> void:
	if not ring_active or globe_count  <= 0:
		return
	globe_count -= 1
	globe_count_label.text = "Globes: " + str(globe_count)
	await get_tree().create_timer(0.5).timeout
	if ring_active:
		spawn_globe(angle)
	else:
		globe_count += 1
	print_stack()

#add globe count plus 1
func add_globe():
	globe_count += 1
	globe_pick_up.play()
	globe_count_label.text = "Globes: " + str(globe_count)
	
	
func lose_life():
	lost_life_tonight = true
	lives_count -= 1
	lives_bubble.visible = false
	lose_life_sound.play()
	if lives_count <= 0:
		get_tree().change_scene_to_file("res://Scenes/end_scene.tscn")
	print(lives_count)
