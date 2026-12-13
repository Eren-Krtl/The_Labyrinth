extends Node2D

@export var winText:Label

func _ready() -> void:
	winText.text = GP.PStats.Health * 10
	GP.PStats.Health = 10
	GP.TickSecond = 1
	GV.CrankInfo.progress = 0

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_game.tscn")

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://mainmenu.tscn")
