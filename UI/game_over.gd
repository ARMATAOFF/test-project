extends CanvasLayer



func _on_button_pressed():
	get_tree().reload_current_scene()
	Globals.points = 0
	Globals.lives = 3


#func _on_restart_button_down() -> void:
	#$restart_sound.play()

func _on_restart_mouse_entered() -> void:
	$restart_up.play()
