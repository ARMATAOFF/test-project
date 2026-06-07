extends Node2D

const ROW_STEP = 20.0

@onready var block_timer := $BlockTimer
@onready var shot_timer := $ShotTimer

var direction := Vector2.RIGHT
var SPEED := 20.0

func _process(delta: float):
	global_position += direction * SPEED * delta

func change_direction():
	
	if block_timer.time_left > 0:
		return
	direction = Vector2.LEFT if direction == Vector2.RIGHT else Vector2.RIGHT
	# global_position.y += ROW_STEP
	block_timer.start()

func _ready():
	_set_random_interval()
	#shot_timer.connect("timeout", _on_shot_timer_timeout)
	
func _set_random_interval():
	var random_interval = randf_range(1, 1.5)
	shot_timer.wait_time = random_interval


func _on_shot_timer_timeout():
	var enemies = get_tree().get_nodes_in_group("enemy")
	if enemies.size() > 0:
		enemies.pick_random().shot()
	_set_random_interval()
