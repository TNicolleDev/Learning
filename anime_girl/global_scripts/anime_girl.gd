extends CharacterBody2D

var her_speed: float = 250.0
var gravity: float = 400.0
var jump_height: float = 200.0
var terminal_velocity: float = 200


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	her_movement(delta)
	move_and_slide()

func her_movement(delta: float):
	var direction = Input.get_axis("move_left","move_right")
	if is_on_ceiling():
		print("I'm on the ceiling")
	if is_on_floor():
		print("I'm on the floor")
	if is_on_wall():
		print("I'm on the wall")
	if Input.is_action_just_pressed("jump") and is_on_floor():
		# if i just make this a while on wall its like a conveyor belt
		jump(jump_height)
	if Input.is_action_just_pressed("jump") and is_on_wall():
		jump(jump_height)
	if Input.is_action_pressed("jump") and is_on_ceiling():
		velocity = Vector2.ZERO
	if not is_on_floor() or not is_on_ceiling():
		velocity.y += gravity * delta
	if velocity.y > terminal_velocity:
		velocity.y = terminal_velocity
	velocity.x = her_speed * direction

func jump(jump_height):
	velocity.y = -jump_height
