extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 100.0

func _ready() -> void:
	animated_sprite_2d.play("idle")

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("Left"):
		move_player(-1,0)
	elif Input.is_action_pressed("Right"):
		move_player(1,0)
	elif Input.is_action_pressed("Up"):
		move_player(0,-1)
	elif Input.is_action_pressed("Down"):
		move_player(0,1)
	elif Input.is_action_pressed("Charge"):
		charge()
	else:
		move_player(0,0)
	move_and_slide()

func move_player(x:float, y:float) -> void:
	velocity.x = x*SPEED
	velocity.y = y*SPEED
	if(x != 0 || y != 0):
		if(x < 0):
			animated_sprite_2d.flip_h = true
		elif (x > 0):
			animated_sprite_2d.flip_h = false
		animated_sprite_2d.play("walk")
	else:
		animated_sprite_2d.play("idle")

func charge():
	animated_sprite_2d.play("charge")
