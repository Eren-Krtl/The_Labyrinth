extends Node2D

var CanExit:bool = true

func _ready() -> void:
	GV.place_cranks()

func _physics_process(delta: float) -> void:
	if(GV.CrankInfo.progress >= 11):
		CanExit = true
		get_node("Exit").visible = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.is_in_group("Player")):
		if(CanExit == false):
			return
		%AnimationPlayer.play("won")
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://game_won.tscn")
