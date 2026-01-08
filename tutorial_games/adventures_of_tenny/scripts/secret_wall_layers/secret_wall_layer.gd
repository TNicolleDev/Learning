extends TileMapLayer


@onready var switch_puzzle_manager: Marker2D = $"../SwitchPuzzleManager"


func disable_secret_wall():
	visible = false
	collision_enabled = false

func enable_secret_wall():
	visible = true
	collision_enabled = true
