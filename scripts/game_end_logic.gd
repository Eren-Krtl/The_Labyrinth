extends Node2D

func _ready() -> void:
	GP.PStats.Health = 10
	GP.TickSecond = 1
	GV.CrankInfo.progress = 0

func _on_play_again_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game.tscn")

func _on_return_to_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://mainmenu.tscn")
