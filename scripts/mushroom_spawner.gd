extends Node2D

@onready var spawn_timer: Timer = $SpawnTimer

@onready var mushroom = load("res://scenes/redMushroom.tscn") 

func _ready() -> void:
	spawn_mushroom()

func _on_timer_timeout() -> void:
	if spawn_timer.is_stopped():
		if find_child("RedMushroom", false, false) == null:
			print("starting timer")
			spawn_timer.start()

func spawn_mushroom() -> void:
	var spawnedMushroom = mushroom.instantiate()
	spawnedMushroom.position = position
	add_child(spawnedMushroom)
	spawn_timer.stop()

func _on_spawn_timer_timeout() -> void:
	spawn_mushroom()
