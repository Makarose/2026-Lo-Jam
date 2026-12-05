extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MenuMusic.start()
	for b in find_children("*", "Button", true, false):
		b.button_down.connect(UISound.click)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_page.tscn")


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
