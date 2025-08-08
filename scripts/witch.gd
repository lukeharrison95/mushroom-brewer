extends CharacterBody2D

@onready var witch_animation: AnimatedSprite2D = $witchAnimation

const SPEED = 100.0

func _ready() -> void:
	witch_animation.play("idle")

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("Left"):
		move_player(-1,0)
	elif Input.is_action_pressed("Right"):
		move_player(1,0)
	else:
		move_player(0,0)
	move_and_slide()

func move_player(x:float, y:float) -> void:
	velocity.x = x*SPEED
	velocity.y = y*SPEED
	if(x != 0 || y != 0):
		if(x > 0):
			witch_animation.flip_h = true
		elif (x < 0):
			witch_animation.flip_h = false
		witch_animation.play("walking")
	else:
		witch_animation.play("idle")
