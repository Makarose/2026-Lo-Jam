extends Node

@export var sun = DirectionalLight3D
@export var day_length = 10

var time = 7.5 #make 3/4 of day_length amount to start game in day time
var is_night: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time += delta
	if time >= day_length: 
		time -= day_length
		
	var day_fraction = time / day_length
	sun.rotation_degrees.x = day_fraction * 360.0	
	
	var now_night = day_fraction < 0.5
	if now_night != is_night:
		is_night = now_night
		if is_night:
			get_tree().get_first_node_in_group("player").can_move = false
			print("Night started")
		else:
			get_tree().get_first_node_in_group("player").can_move = true
			print("Day started")
