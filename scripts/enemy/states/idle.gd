extends State

func Physics_process(delta: float):
	var direction = Self.position.direction_to(GE.TargetLocation) 
	Self.velocity = direction * GE.EnemyInfo.speed * GP.TickSecond
