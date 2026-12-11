extends Node

var Player:CharacterBody2D
var Flashlight:PointLight2D
var SurroundLight:PointLight2D
var Camera:Camera2D
var AniPlayer:AnimationPlayer

var PStats = {
	"Speed": 300,
	}

var TickSecond:float = 1

func lever_cranked():
	TickSecond -= 0.05
	Camera.position_smoothing_speed /= TickSecond 
	Flashlight.enabled = false
	SurroundLight.enabled = false
	await get_tree().create_timer(0.1).timeout
	SurroundLight.enabled = true
	Flashlight.enabled = true

	# randomize the map gafdkasdfkasjk;l
	var NavRegion:NavigationRegion2D = get_tree().current_scene.get_node("NavigationRegion2D")
	NavRegion.bake_navigation_polygon()
