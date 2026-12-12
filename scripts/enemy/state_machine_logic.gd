extends Node2D

@export var current_state:String
@export var running_state:State

@export var states:Dictionary = {}

func _ready() -> void:
	for i in get_children():
		states.set(i.name.to_lower(), i)
	
	await get_tree().create_timer(0.1).timeout

	current_state = "idle"

func _physics_process(delta: float) -> void:
	if(states.has(current_state.to_lower())):
		running_state = states.get(current_state.to_lower())
	if(running_state != null):
		running_state.Physics_process(delta)
	
