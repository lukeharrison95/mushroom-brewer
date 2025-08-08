extends StaticBody2D

class_name RedMushroom

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _on_timer_timeout() -> void:
	animated_sprite_2d.play("idle")
	

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action("Collect"):
		animated_sprite_2d.play("collect")
		await animated_sprite_2d.animation_finished
		queue_free()
