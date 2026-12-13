extends CharacterBody2D

signal Player_Died

var Player_dead:bool = false 

var direction:Vector2 = Vector2.ZERO

func _ready() -> void:
	GP.Player = self
	GP.Flashlight = %Flashlight
	GP.SurroundLight = get_node("SurroundLight")
	GP.Camera = get_node("Camera2D")
	GP.AniPlayer = %AniPlayer

func _physics_process(delta: float) -> void:
	move_logic()
	health_logic()
	flashlight_logic()

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("shine_flashlight")):
		GP.AniPlayer.play("shine_flashlight")

func move_logic():
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	self.velocity = direction * GP.PStats.Speed / GP.TickSecond
	move_and_slide()

func flashlight_logic():
	%Flashlight.look_at(get_global_mouse_position())

func health_logic():
	if(Player_dead == true):
		return
	if(GP.PStats.Health <= 0):
		emit_signal("Player_Died")
		Player_dead = true
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://game_end.tscn")
