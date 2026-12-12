extends CharacterBody2D

var PlayerInRange:bool = false
var Cranking:bool = false

var CrankTime:float = 2
@onready var CrankTimer:float = CrankTime

func _physics_process(delta: float) -> void:
	if(Cranking == true && PlayerInRange == true):
		CrankTimer -= delta
		GV.CrankInfo.time = CrankTimer
		if(CrankTimer <= 0):
			GV.lever_cranked()
			self.queue_free()
	else:
		CrankTimer = 2

func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("crank")):
		Cranking = true
		GV.CrankInfo.isCranking = true
	if(event.is_action_released("crank")):
		Cranking = false
		GV.CrankInfo.isCranking = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.is_in_group("Player")):
		PlayerInRange = true
		GP.AniPlayer.play("crank_up")
		GV.CrankInfo.canCrank = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.is_in_group("Player")):
		PlayerInRange = false
		GP.AniPlayer.play("crank_down")
		GV.CrankInfo.canCrank = false
