#AT_Player

extends CharacterBody2D
class_name Player


@onready var interact_area: Area2D = $InteractArea
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var player_speed: float = 100
@export var push_strength:float = 50
@export var player_acceleration: float = 25
@export var knock_back_strength:float = 200
var is_attacking:bool = false
var can_interact: bool = false

func _ready() -> void:
	position = SceneManager.player_spawn_position	
	$Sword.visible = false
	
func _process(delta: float) -> void:
	update_treasure_label()
	update_hp_bar()
	
func _physics_process(delta: float) -> void:
	if PlayerManager.player_hp <= 0:
		return
	if Input.is_action_just_pressed("interact") and not is_attacking:
		attack()
	if not is_attacking:
		movement_logic()
	interaction_logic()
	block_pushing_logic()
	movement_animation_logic()
	move_and_slide()

func movement_animation_logic():
	if velocity.y < 0:
		animated_sprite.play("walk_up")
	elif velocity.y > 0:
		animated_sprite.play("walk_down")
	elif velocity.x < 0:
		animated_sprite.play("walk_left")
	elif  velocity.x > 0:
		animated_sprite.play("walk_right")
	else:
		animated_sprite.stop()

func block_pushing_logic():
	var collision: KinematicCollision2D = get_last_slide_collision()
	if collision:
		var collider_node = collision.get_collider()
		# print(collision.get_angle())
		print(collider_node.name)
		if collider_node.is_in_group("pushable"):
			var collision_normal: Vector2 = collision.get_normal()
			print(collision_normal)
			collider_node.apply_central_force(-collision_normal * push_strength)

func movement_logic():
	var move_vector : Vector2 = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = velocity.move_toward(move_vector * player_speed, player_acceleration) 

func interaction_logic():
	if velocity.y < 0:
		interact_area.position = Vector2(0,-10)
	elif velocity.y > 0:
		interact_area.position = Vector2(0,10)
	elif velocity.x < 0:
		interact_area.position = Vector2(-10,0)
	elif  velocity.x > 0:
		interact_area.position = Vector2(10,0)



func update_treasure_label():
	var treasure_amount:int = SceneManager.opened_chests.size()
	%TreasureLabel.text = str(treasure_amount)

func update_hp_bar():
	
	if PlayerManager.player_hp == 4:
		%HPBar.play("4_hp")
	elif PlayerManager.player_hp == 3:
		%HPBar.play("3_hp")
	elif PlayerManager.player_hp == 2:
		%HPBar.play("2_hp")
	elif PlayerManager.player_hp == 1:
		%HPBar.play("1_hp")
	else:
		%HPBar.play("0_hp")

func die():
	$AnimatedSprite2D.play("death")
	await get_tree().create_timer(2).timeout
	PlayerManager.player_hp = 4
	get_tree().call_deferred("reload_current_scene")

func attack():
	if not can_interact:
		$Sword.visible = true
		%WeaponHitBox.monitoring = true
		swing_weapon_sfx()
		$Sword/AttackDurationTimer.start()
		is_attacking = true
		velocity = Vector2.ZERO
		var current_animation: String = animated_sprite.animation
		print(current_animation)
		
		if current_animation == "walk_right":
			animated_sprite.play("attack_right")
			$Sword/AnimationPlayer.play("attack_right")
		elif current_animation == "walk_left":
			animated_sprite.play("attack_left")
			$Sword/AnimationPlayer.play("attack_left")
		elif current_animation == "walk_up":
			animated_sprite.play("attack_up")
			$Sword/AnimationPlayer.play("attack_up")
		elif current_animation == "walk_down":
			animated_sprite.play("attack_down")
			$Sword/AnimationPlayer.play("attack_down")

func _on_interact_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("interactable"):
		body.can_interact = true
		can_interact = true
func _on_interact_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("interactable"):
		body.can_interact = false
		can_interact = false

func _on_hit_box_body_entered(body: Node2D) -> void:
	print("You just took a hit %s, your hp when from %d" %[PlayerManager.player_name,PlayerManager.player_hp])
	PlayerManager.player_hp -= 1
	print(" to %d" % PlayerManager.player_hp)
	play_dmg_sfx()
	if PlayerManager.player_hp < 1:
		die()
	var distance_to_player :Vector2 = global_position - body.global_position
	var knockback_direction : Vector2 = distance_to_player.normalized()
	velocity += knockback_direction * body.knockback_strength
	
	var flash_white_color: Color = Color(50,50,50)
	modulate = flash_white_color
	
	await get_tree().create_timer(0.2).timeout
	
	var original_color: Color = Color(1,1,1)
	modulate = original_color

func _on_weapon_hit_box_body_entered(body: CharacterBody2D) -> void:
	var distance_to_enemy: Vector2 = body.global_position - global_position
	var knockback_direction: Vector2 = distance_to_enemy.normalized()
	
	#doesn't work because slimes velocity updates every frame
	if body.is_in_group("enemies"):
		body.velocity += knockback_direction * knock_back_strength
		body.take_damage(1)
		print("entered an enemy")

func _on_attack_duration_timer_timeout() -> void:
	$Sword.visible = false
	%WeaponHitBox.monitoring = false
	is_attacking = false
	
	var current_animation: String = animated_sprite.animation
	print(current_animation)
	if current_animation == "attack_right":
		animated_sprite.play("walk_right")
	elif current_animation == "attack_left":
		animated_sprite.play("walk_left")
	elif current_animation == "attack_up":
		animated_sprite.play("walk_up")
	elif current_animation == "attack_down":
		animated_sprite.play("walk_down")
	
func play_dmg_sfx():
	$DmgSFX.play()

func swing_weapon_sfx():
	$Sword/WeaponSFX.play()
