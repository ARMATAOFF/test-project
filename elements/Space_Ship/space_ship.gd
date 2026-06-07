extends CharacterBody2D

const BULLET_SCENE = preload("res://elements/bullet/bullet.tscn")

const SPEED = 130.0

func _physics_process(_delta: float):
	if Input.is_action_just_pressed("shot"):
		shot()

	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED
	move_and_slide()

func shot():
	var bullet = BULLET_SCENE.instantiate()
	bullet.global_position = global_position + Vector2(0,-19)
	add_child(bullet)
	$"../shot_sound".play()

func take_damage():
	Globals.change_lives(-1)
