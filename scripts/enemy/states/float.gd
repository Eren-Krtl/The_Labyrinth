extends State

var can_look:bool = true

func Physics_process(delta: float):
	rotation_logic()
	Self.velocity = Self.transform.x * GE.EnemyInfo.speed * 2 / GP.TickSecond
	music_logic()

func rotation_logic():
	if(can_look == true):
		Self.look_at(Player.global_position)
		can_look = false
		await get_tree().create_timer(1.3*GP.TickSecond).timeout
		can_look = true

func music_logic():
	var Music:AudioStreamPlayer = Self.get_node("ChaseMusic")
	if(Music.playing == false):
		Music.volume_db = 10
		Music.play()
