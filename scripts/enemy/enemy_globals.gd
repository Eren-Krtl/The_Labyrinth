extends Node

var EnemyInfo = {
	"speed" = 300,
	}

var Enemy:CharacterBody2D
var NavAgent:NavigationAgent2D

var TargetLocation:Vector2 = Vector2.ZERO
