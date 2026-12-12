extends Node2D

var button_type = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	button_type = "start"
	$Fade_transition.show()
	$Fade_transition/fadetimer.start()
	$Fade_transition/AnimationPlayer.play("fade_in")

func _on_option_pressed() -> void:
	button_type = "options"
	$Fade_transition.show()
	$Fade_transition/fadetimer.start()
	$Fade_transition/AnimationPlayer.play("fade_in")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_fadetimer_timeout() -> void:
	if button_type == "start":
		get_tree().change_scene_to_file("res://main_game.tscn")
	elif button_type == "options":
		get_tree().change_scene_to_file("res://options.tscn")
