extends Node
class_name State

@onready var Self:CharacterBody2D = GE.Enemy
@onready var NavAgent:NavigationAgent2D = GE.NavAgent
@onready var Player:CharacterBody2D = GP.Player
@onready var StateMachine:Node2D

func _physics_process(delta: float) -> void:
	if(Self == null):
		Self = GE.Enemy
	if(NavAgent == null):
		NavAgent = GE.NavAgent
	if(Player == null):
		Player = GP.Player
	if(Self != null && StateMachine == null):
		StateMachine = Self.get_node("StateMachine")

func Ready():
	pass

func Physics_process(delta: float):
	pass

func Process(delta: float):
	pass

func Exit():
	pass
