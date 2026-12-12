extends Node
class_name State

@onready var Self = GE.Enemy
@onready var NavAgent = GE.NavAgent
@onready var Player = GP.Player

func _physics_process(delta: float) -> void:
	if(Self == null):
		Self = GE.Enemy
	if(NavAgent == null):
		NavAgent = GE.NavAgent
	if(Player == null):
		Player = GP.Player

func Ready():
	pass

func Physics_process(delta: float):
	pass

func Process(delta: float):
	pass

func Exit():
	pass
