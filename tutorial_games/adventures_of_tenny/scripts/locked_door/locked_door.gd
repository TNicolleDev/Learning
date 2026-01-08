extends StaticBody2D

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

@export var buttons_needed: int = 1

var buttons_pressed: int = 0


func _on_puzzle_button_pressed() -> void:
	print("the button is being pressed")
	buttons_pressed += 1
	if buttons_pressed >= buttons_needed:
		collision_shape.call_deferred("set_disabled",true)
		sprite.set_visible(false)

func _on_puzzle_button_unpressed() -> void:
	print("the button is unpressed")
	buttons_pressed -= 1
	if buttons_pressed <= buttons_needed:
		collision_shape.call_deferred("set_disabled",false)
		sprite.set_visible(true)
