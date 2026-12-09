extends CharacterBody2D

var direction:Vector2 = Vector2.ZERO

func _ready() -> void:
	GP.Player = self
	GP.Flashlight = %Flashlight
	GP.SurroundLight = get_node("SurroundLight")

func _physics_process(delta: float) -> void:
	move_logic()
	flashlight_logic()

func move_logic():
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	self.velocity = direction * GP.PStats.Speed * GP.TickSecond
	move_and_slide()

func flashlight_logic():
	%Flashlight.look_at(get_global_mouse_position())
