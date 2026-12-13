extends State

var can_look:bool = true
var repeat:int = 0

func Physics_process(delta: float):
	rotation_logic()
	Self.velocity = Self.transform.x * GE.EnemyInfo.speed * 2 / GP.TickSecond
	music_logic()
	repeat_logic()

func rotation_logic():
	if(can_look == true):
		Self.look_at(Player.global_position)
		can_look = false
		await get_tree().create_timer(1.3*GP.TickSecond).timeout
		can_look = true
		repeat += 1

func music_logic():
	var Music:AudioStreamPlayer = Self.get_node("ChaseMusic")
	if(Music.playing == false):
		Music.volume_db = 10
		Music.play()

func repeat_logic():
	if(repeat >= 3):
		StateMachine.current_state = "idle"
		repeat = 0
