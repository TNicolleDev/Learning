
extends StaticBody2D
# process mode is set to always to allow you to unpause the game when interacting
@onready var dialogue_label: Label = $CanvasLayer/DialogueLabel
var can_interact:bool = false
var dialogue_index: int = 0
@export var dialogue_lines:Array[String] = []

@onready var canvas_layer: CanvasLayer = $CanvasLayer

func _ready() -> void:
	$CanvasLayer.visible = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact") and can_interact:
		$AudioStreamPlayer2D.play()
		if dialogue_index < dialogue_lines.size():
			$CanvasLayer.visible = true
			get_tree().paused = true
			dialogue_label.text = dialogue_lines[dialogue_index]
			dialogue_index +=1
		else:
			$CanvasLayer.visible = false
			get_tree().paused = false
			dialogue_index = 0
