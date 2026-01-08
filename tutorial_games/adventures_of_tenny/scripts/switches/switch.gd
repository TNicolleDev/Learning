extends StaticBody2D

signal switch_activated
signal switch_deactivated
var can_interact: bool = false
var is_activated: bool = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and can_interact:
		if is_activated:
			deactivate_switch()
		else:
			activate_switch()

func activate_switch():
	$AnimatedSprite2D.play("activated")
	$AudioStreamPlayer2D.pitch_scale = 1.0
	$AudioStreamPlayer2D.play()
	is_activated = true
	switch_activated.emit()

func deactivate_switch():
	$AnimatedSprite2D.play("deactivated")
	$AudioStreamPlayer2D.pitch_scale = 0.8
	$AudioStreamPlayer2D.play()
	is_activated = false
	switch_deactivated.emit()
