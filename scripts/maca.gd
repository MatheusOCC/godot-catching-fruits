extends Area2D

class_name Maca

signal on_maca_off_screen

@export var speed: float = randf_range(50,150)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	position.y += speed * delta
	if position.y >  get_viewport_rect().size.y:
		on_maca_off_screen.emit()
		set_process(false)
		queue_free()
