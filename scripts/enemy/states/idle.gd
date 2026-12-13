extends State

var Switching:bool = false

func Physics_process(delta: float):
	var direction = Self.position.direction_to(GE.TargetLocation) 
	Self.velocity = direction * GE.EnemyInfo.speed * GP.TickSecond
	Self.look_at(Player.position)

	var Music:AudioStreamPlayer = Self.get_node("NormalMusic")
	if(Music.playing == false):
		Music.play()
	switch_logic()
	

func switch_logic():
	if(Switching == false):
		Switching = true
		await get_tree().create_timer(2/GP.TickSecond).timeout
		StateMachine.current_state = "float"
		Switching = false
