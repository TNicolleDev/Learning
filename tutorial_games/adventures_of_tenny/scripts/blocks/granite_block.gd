extends RigidBody2D
#@onready var granite_block: RigidBody2D = $"."
#@export var push_speed: float = 50
#func _physics_process(delta: float) -> void:
	##var collision: KinematicCollision2D = get_last_slide_collision()
	##if collision:
		##var collider_node = collision.get_collider()
		### print(collision.get_angle())
		##print(collider_node.name)
		##if collider_node.is_in_group("pushable"):
			##var collision_normal: Vector2 = collision.get_normal()
			##print(collision_normal)
			##collider_node.apply_central_force(-collision_normal * push_strength)
	#get_moved()
	#
#func get_moved():
	#print(get_colliding_bodies())
	#print(get_contact_count())
	##pass
#
#
#func _on_area_2d_body_entered(body: Node2D) -> void:
	#if body is Player:
		#print("Player Entered")
		#var collision:KinematicCollision2D = body.get_last_slide_collision()
		#print(collision)
		#if collision:
			#var collider_node = collision.get_collider()
			#print(collider_node)
			#var collision_normal:Vector2 = collision.get_normal()
			#print(collision_normal)
			#collider_node.apply_impulse(-collision_normal * push_speed)
