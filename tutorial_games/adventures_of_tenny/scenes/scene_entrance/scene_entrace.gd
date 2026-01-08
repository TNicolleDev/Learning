#Scene Entrance

extends Area2D

@export var scene_file: String
@export var player_spawn_position: Vector2

func _ready() -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		SceneManager.player_spawn_position = player_spawn_position
		get_tree().change_scene_to_file.call_deferred(scene_file)


func _on_body_exited(body: Node2D) -> void:
	print("Player Exited")
