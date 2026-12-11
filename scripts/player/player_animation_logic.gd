extends AnimatedSprite2D

@export var LeverProgressBar:TextureProgressBar

var player = self.get_parent()

# -- Shortened version of direction to sprite that determines what the sprite should be and playes an aniimation accordingly
var DtoS = {
	"(0.0, 1.0)": "back",
	"(0.0, -1.0)": "front",
	"(-1.0, 0.0)": "left",
	"(1.0, 0.0)": "right",
	}

func _input(event: InputEvent) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if(abs(direction.x - direction.y) == 1):
		self.animation = DtoS[str(direction)]

func _physics_process(delta: float) -> void:
	if(GV.CrankInfo.isCranking == false):
		LeverProgressBar.value = 2
	else:
		LeverProgressBar.value = GV.CrankInfo.time
