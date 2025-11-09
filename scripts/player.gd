extends Area2D

class_name Player

@export var speed: float = 150.0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	if Input.is_action_pressed("left"):
		position.x -= delta * speed
	elif Input.is_action_pressed("right"):
		position.x += delta * speed
