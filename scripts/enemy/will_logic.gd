extends CharacterBody2D

@onready var NavAgent:NavigationAgent2D = get_node("NavigationAgent")

func _ready() -> void:
	GE.Enemy = self
	GE.NavAgent = NavAgent

func _physics_process(delta: float) -> void:
	move_and_slide()
	target_logic()

func target_logic():
	NavAgent.target_position = GP.Player.position
	GE.TargetLocation = NavAgent.get_next_path_position()
