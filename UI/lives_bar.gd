extends HBoxContainer

@onready var Hurt_sound: AudioStreamPlayer = $"../../../../../Hurt"

var RECT_SCENE = preload("res://UI/live_rect.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	Events.lives_changed.connect(update_lives)
	
	# ИСПРАВЛЕНО: Теперь сигнал корректно передает переменную _lives в пустоту,
	# а функция hurt() вызывается без конфликтов
	Events.lives_changed.connect(func(_lives): hurt())
	
	update_lives(Globals.lives)

func hurt():
	Hurt_sound.play() # Так код будет работать быстрее и аккуратнее

func update_lives(lives: int):
	if lives < 0:
		return
	var diff = lives - get_child_count()
	for i in range(abs(diff)):
		if diff > 0:
			add_live()
		else:
			remove_live()
func add_live():
	add_child(RECT_SCENE.instantiate())
func remove_live():
	get_child(0).queue_free()
