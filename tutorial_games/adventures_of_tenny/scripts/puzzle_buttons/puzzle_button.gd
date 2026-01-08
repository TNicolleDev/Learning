extends Area2D
signal pressed
signal unpressed

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var is_single_use: bool = false

var bodies_on_top:int = 0


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("pushable") or body is Player:
		bodies_on_top += 1
		
		if bodies_on_top == 1:
			print("I'm pressed")
			pressed.emit()
			$AudioStreamPlayer2D.pitch_scale = 1.5
			$AudioStreamPlayer2D.play()
		if bodies_on_top > 0:
			animated_sprite.play("pressed")


func _on_body_exited(body: Node2D) -> void:
	if is_single_use:
		return
	bodies_on_top -= 1
	$AudioStreamPlayer2D.pitch_scale = 1.0
	$AudioStreamPlayer2D.play()
	if bodies_on_top < 1:
		print("I'm unpressed")
		unpressed.emit()
		animated_sprite.play("unpressed")
