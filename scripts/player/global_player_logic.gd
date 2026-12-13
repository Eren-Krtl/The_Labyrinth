extends Node

var Player:CharacterBody2D
var Flashlight:PointLight2D
var SurroundLight:PointLight2D
var Camera:Camera2D
var AniPlayer:AnimationPlayer

var PStats = {
	"Speed": 450,
	"Health": 10,
	}

var TickSecond:float = 1

func flicker_lights():
	Flashlight.enabled = false
	SurroundLight.enabled = false
	await get_tree().create_timer(0.1).timeout
	SurroundLight.enabled = true
	Flashlight.enabled = true
