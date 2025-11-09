extends Node2D

@export var maca_scene: PackedScene

@onready var score_label : Label = $Score
@onready var timer = $Timer
@onready var apple_sound = $AudioStreamPlayer2D
@onready var bgm = $AudioStreamPlayer
@onready var lose_soud = $AudioStreamPlayer2

var _score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	bgm.play()

func stop_all():
	timer.stop()
	for child in get_children():
		child.set_process(false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func spawn_maca():
	var new_maca: Maca = maca_scene.instantiate()
	var xpos: float = randf_range(70, 1050)
	new_maca.on_maca_off_screen.connect(game_over)
	new_maca.position = Vector2(xpos, -50)
	add_child(new_maca)

func game_over():
	stop_all()
	bgm.stop()
	lose_soud.play()

func _on_timer_timeout():
	spawn_maca()

func _on_player_area_entered(area):
	_score += 1
#	$Score.text = "%05d" % _score
	$Score.text = "%d" % _score
	apple_sound.position = area.position
	apple_sound.play()
	area.queue_free()
