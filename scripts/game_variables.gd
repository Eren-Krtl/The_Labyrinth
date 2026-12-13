extends Node

var CrankPac:PackedScene = load("res://crank.tscn")
var WillPac:PackedScene = load("res://will.tscn")

var CrankInfo = {
	"canCrank" = false,
	"isCranking" = false,
	"time" = 2,
	"progress" = 0
	}


func place_cranks():
	if(get_tree().current_scene == null):
		return
	var CPositions = get_tree().current_scene.get_node("CrankPositions")
	var positions:Array[int]
	for i in range(11):
		var random = randi_range(0,19)
		if(positions.find(random) == -1):
			positions.append(random)
		else:
			var trandom = random
			while true:
				trandom = wrapi(trandom+1, 0, 19)
				if(positions.find(trandom) == -1):
					positions.append(trandom)
					break
	print(positions)
	for i in positions:
		instantiate_cranks(CPositions.get_child(i).global_position)

				
func instantiate_cranks(pos:Vector2):
	var PreCrank = CrankPac.instantiate()
	PreCrank.global_position = pos
	get_tree().current_scene.add_child(PreCrank)

func lever_cranked():
	GP.TickSecond -= 0.05
	GP.Camera.position_smoothing_speed /= GP.TickSecond 
	GP.flicker_lights()
	CrankInfo.progress += 1
	randomize_map()

func randomize_map():
	# randomize the map
	var NavRegion:NavigationRegion2D = get_tree().current_scene.get_node("NavigationRegion2D")
	NavRegion.bake_navigation_polygon()
