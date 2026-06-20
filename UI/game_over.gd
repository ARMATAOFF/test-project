extends CanvasLayer

func _ready() -> void:
	# Делаем курсор видимым и освобождаем его из игрового окна
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed():
	get_tree().reload_current_scene()
	Globals.points = 0
	Globals.lives = 3

func _on_restart_mouse_entered() -> void:
	$restart_up.play()
