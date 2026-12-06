extends Node

signal night_changed(night: bool)
signal transition_warning

@onready var day_music: AudioStreamPlayer = $DayMusic
@onready var night_music: AudioStreamPlayer = $NightMusic

@export var sun: DirectionalLight3D
@export var anim_sky: AnimationPlayer
@export var day_length = 10.0
@export var time = 5.0 # day_length * 0.5 = start of day
@export var day_enemy_scene: PackedScene
@export var night_enemy_scene: PackedScene
@onready var sun_pivot: Node3D = %SunPivot
@export var spawn_radius: float = 20
@export var time_bar: TextureProgressBar


var last_lives: int = 3
var is_night: bool = false:
	set(value):
		if value == is_night:
			return
		is_night = value
		night_changed.emit(is_night)
var dawn_frozen: bool = false
var warned: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim_sky.assigned_animation = "day_cycle"
	day_music.play()
	time = day_length * 0.5
	sun_pivot.rotation_degrees.y = 90.0
	var day_enemy = day_enemy_scene.instantiate()
	var angle := randf() * TAU
	var dist: float = sqrt(randf()) * spawn_radius
	day_enemy.position = Vector3(cos(angle) * dist, 1, sin(angle) * dist)
	add_child(day_enemy)
	print(day_enemy.global_position)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dawn_frozen:
		return
	var player = get_tree().get_first_node_in_group("player")
	if player.lives_count < last_lives:
		last_lives = player.lives_count
		time = day_length * 0.5
		warned = false
	time += delta
	if time >= day_length: 
		time -= day_length
		
	var time_to_switch: float
	if time < day_length * 0.5:
		time_to_switch = day_length * 0.5 - time
	else:
		time_to_switch = day_length - time
	
	if time_to_switch <= 1.0 and not warned:
		warned = true
		transition_warning.emit()
	
	time_bar.value = 1.0 - fmod(time / day_length + 0.5, 1.0)
		
	var day_fraction = time / day_length
	anim_sky.seek(day_fraction, true)
	sun.rotation_degrees.x = day_fraction * 360.0	
	
	var now_night = day_fraction < 0.5
	if now_night != is_night:
		warned = false
		is_night = now_night
		if is_night:
			day_music.stop()
			night_music.play()
			get_tree().get_first_node_in_group("player").can_move = false
			for day_enemy in get_tree().get_nodes_in_group("day_enemy"):
				day_enemy.queue_free()
			var night_enemy = night_enemy_scene.instantiate()
			var angle := randf() * TAU
			var dist: float = sqrt(randf()) * spawn_radius
			night_enemy.position = Vector3(cos(angle) * dist, 0, sin(angle) * dist)
			add_child(night_enemy)	
			print("Night started")
			print(night_enemy.global_position)
		else: #day starts
			freeze_for_dawn()
			for night_enemy in get_tree().get_nodes_in_group("night_enemy"):
				night_enemy.queue_free()
			for ring_globes in get_tree().get_nodes_in_group("ring globes"):
				ring_globes.queue_free()
			var day_enemy = day_enemy_scene.instantiate()
			var angle := randf() * TAU
			var dist: float = sqrt(randf()) * spawn_radius
			day_enemy.position = Vector3(cos(angle) * dist, 0, sin(angle) * dist)
			add_child(day_enemy)	
			print("Day started")
			print(day_enemy.global_position)
			
func freeze_for_dawn() -> void:
	dawn_frozen = true
	night_music.stop()
	var sfx := AudioStreamPlayer.new()
	sfx.stream = preload("res://Assets/SFX/Items/gem_collect.wav")
	add_child(sfx)
	sfx.play()
	await sfx.finished
	sfx.queue_free()
	day_music.play()
	get_tree().get_first_node_in_group("player").can_move = true
	dawn_frozen = false
