extends Node2D

@export var speed := 300.0
@export var ball_path := NodePath("../Ball") # Make sure path is correct

var ball

func _ready():
	ball = get_node(ball_path)

func _process(delta):
	if not ball:
		return

	if ball.position.y > position.y:
		position.y += speed * delta
	elif ball.position.y < position.y:
		position.y -= speed * delta
