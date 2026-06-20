extends Node2D

const GAME_OVER_SCENE = preload("res://UI/game_over.tscn")

var is_game_over := false

func _ready():
	# Чистые, рабочие сигналы
	Events.lives_changed.connect(func(_lives): check_player_death())
	Events.enemy_died.connect(check_enemy_count)
	
	# Мышка скрыта, но может вылезать за края, чтобы потянуть за угол
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

# 1. Проверка чисто на проигрыш
func check_player_death():
	if Globals.lives == 0:
		is_game_over = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().call_group("bullets", "queue_free")
		
		add_child(GAME_OVER_SCENE.instantiate())
		_clear_level_entities()

# 2. Проверка чисто на победу
func check_enemy_count():
	var enemies = get_tree().get_nodes_in_group("enemy")
	if enemies.size() <= 1:
		is_game_over = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().call_group("bullets", "queue_free")
		
		add_child(GAME_OVER_SCENE.instantiate())
		_clear_level_entities()

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_APPLICATION_FOCUS_OUT:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		NOTIFICATION_APPLICATION_FOCUS_IN:
			if not is_game_over:
				Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _clear_level_entities():
	for player in get_tree().get_nodes_in_group("player"):
		player.queue_free()
	for enemy in get_tree().get_nodes_in_group("enemy"):
		enemy.queue_free()
	for hud in get_tree().get_nodes_in_group("hud"):
		hud.queue_free()

func _input(event):
	if event is InputEventKey and event.pressed and event.keycode == KEY_F11:
		toggle_fullscreen()

func toggle_fullscreen():
	var current_mode = DisplayServer.window_get_mode()
	if current_mode == DisplayServer.WINDOW_MODE_WINDOWED:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
