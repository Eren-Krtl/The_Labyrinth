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
	if(running_state != null):
		if(running_state.name.to_lower() != current_state.to_lower()):
			print("switched")
	if(states.has(current_state.to_lower())):
		running_state = states.get(current_state.to_lower())
		running_state.Ready()
	if(running_state != null):
		running_state.Physics_process(delta)
	
