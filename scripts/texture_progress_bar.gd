extends TextureProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_value = 100
	value = 0
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func update_process(remaining_time: float, total_time: float) -> void:
	visible = true
	value = ((total_time-remaining_time)/total_time)*100
	
func reset_progress() -> void:
	value = 0
	visible = false
