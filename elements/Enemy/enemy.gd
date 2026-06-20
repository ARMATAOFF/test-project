extends CharacterBody2D

const BULLET_SCENE = preload("res://elements/enemy_bullet/enemy_bullet.tscn")

@onready var raycast_left := $RayCastLeft
@onready var raycast_right := $RayCastRight

func _physics_process(_delta):
	if raycast_left.is_colliding() or raycast_right.is_colliding():
		get_tree().call_group("enemy_group", "change_direction")
func destroy():
	Globals.change_points(20)
	Events.enemy_died.emit()
	queue_free()
	$"../../dies_enemy".play()

func shot(): # или как она у тебя называется, например, shoot()
	var bullet = BULLET_SCENE.instantiate()
	
	# Устанавливаем пуле глобальную позицию слайма перед добавлением на сцену
	bullet.global_position = global_position + Vector2(0, 10.0)
	
	# ИСПРАВЛЕНО: добавляем пулю на текущую активную сцену (уровень)
	get_tree().current_scene.add_child(bullet)
	
	# Твой код звука выстрела, если он тут есть:
	$"../../shot_enemy".play()
