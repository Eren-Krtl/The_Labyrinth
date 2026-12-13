extends AnimatedSprite2D

@export var LeverProgressBar:TextureProgressBar
@export var HealthProgressBar:TextureProgressBar
@export var OutOfTenLabel:Label

var player = self.get_parent()

# -- Shortened version of direction to sprite that determines what the sprite should be and playes an aniimation accordingly
var DtoS = {
	"(0.0, 1.0)": "back",
	"(0.0, -1.0)": "front",
	"(-1.0, 0.0)": "left",
	"(1.0, 0.0)": "right",
	}

var face_direction:Vector2 = Vector2(0.0, 1.0)

func _input(event: InputEvent) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if(direction == Vector2.ZERO):
		var search:String = DtoS[str(face_direction)] + "_stop"
		self.animation = search
	if(abs(direction.x - direction.y) == 1):
		self.animation = DtoS[str(direction)]
		face_direction = direction

func _physics_process(delta: float) -> void:
	health_bar_logic()
	lever_list()
	if(GV.CrankInfo.isCranking == false):
		LeverProgressBar.value = 2
	else:
		LeverProgressBar.value = GV.CrankInfo.time

func health_bar_logic():
	HealthProgressBar.value = GP.PStats.Health

func _on_player_died() -> void:
	GP.AniPlayer.play("game_lost")

func lever_list():
	var written_text:String = str(GV.CrankInfo.progress) + "/11"
	OutOfTenLabel.text = written_text
	if(GV.CrankInfo.progress >= 11):
		OutOfTenLabel.get_parent().get_node("Panel").visibility = true
