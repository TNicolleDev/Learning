extends CharacterBody2D


var target: Node2D
var speed:float = 30.0
var acceleration: float = 10.0
var knockback_strength: float = 400
var hp: int = 5

func _physics_process(delta: float) -> void:
	if hp < 1:
		return
	chase_target()
	animate_enemy()
	move_and_slide()

func chase_target():
	if target:
		var distance_to_player = target.global_position - global_position
		var direction_normal:Vector2 = distance_to_player.normalized()
		#velocity = direction_normal * speed
		velocity = velocity.move_toward(direction_normal * speed, acceleration)
		#print(velocity)
func animate_enemy():
	var normal_velocity: Vector2 = velocity.normalized()
	
	if normal_velocity.x > 0.707:
		$AnimatedSprite2D.play("walk_right")
	elif normal_velocity.x < -0.707:
		$AnimatedSprite2D.play("walk_left")
	elif normal_velocity.y < -0.707:
		$AnimatedSprite2D.play("walk_up")
	else:
		$AnimatedSprite2D.play("walk_down")
		
func take_damage(damage: int):
	hp -= damage
	if hp < 1:
		die()
	print(hp)
	play_dmg_sfx()
	var flashing_color = Color(100,0,0)
	modulate = flashing_color
	await get_tree().create_timer(.2).timeout
	var original_color = Color(1,1,1)
	modulate = original_color
	
		
func die():
	$GPUParticles2D.emitting = true
	$AnimatedSprite2D.visible = false
	$CollisionShape2D.set_deferred("disabled", true)
	await get_tree().create_timer(0.5).timeout
	queue_free()

func _on_detection_zone_body_entered(body: Node2D) -> void:
	if body is Player:
		target = body

func play_dmg_sfx():
	$DmgSFX.play()
