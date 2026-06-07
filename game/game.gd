extends Node2D

const GAME_OVER_SCENE = preload("res://UI/game_over.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	Events.lives_changed.connect(func(lives): check_game_over())
	Events.enemy_died.connect(check_game_over)

func check_game_over():
	var enemies = get_tree().get_nodes_in_group("enemy")
	if Globals.lives == 0 or enemies.size() <= 1:
		add_child(GAME_OVER_SCENE.instantiate())
		for player in get_tree().get_nodes_in_group("player"):
			player.queue_free()
		for enemy in get_tree().get_nodes_in_group("enemy"):
			enemy.queue_free()
		for hud in get_tree().get_nodes_in_group("hud"):
			hud.queue_free()
