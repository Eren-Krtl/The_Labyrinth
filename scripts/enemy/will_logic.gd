extends CharacterBody2D

@onready var NavAgent:NavigationAgent2D = get_node("NavigationAgent")

var CollidingWPlayer:bool = false

func _ready() -> void:
	GE.Enemy = self
	GE.NavAgent = NavAgent

func _physics_process(delta: float) -> void:
	move_and_slide()
	health_drain(delta)
	target_logic()

func target_logic():
	NavAgent.target_position = GP.Player.position
	GE.TargetLocation = NavAgent.get_next_path_position()

func health_drain(delta:float):
	if(CollidingWPlayer == true):
		GP.PStats.Health -= delta


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.is_in_group("Player")):
		CollidingWPlayer = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.is_in_group("Player")):
		CollidingWPlayer = false
