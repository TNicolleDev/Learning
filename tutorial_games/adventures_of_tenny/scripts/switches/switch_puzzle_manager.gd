extends Marker2D

signal puzzle_succeeded
signal puzzle_failed

@export var target_score:int = 0
var score: int


	
func increase_score():
	score += 1
	print(score)
	#print(target_score)
	if score > target_score:
		puzzle_succeeded.emit()
		
func decrease_score():
	score -= 1
	print(score)
	if score < target_score:
		puzzle_failed.emit()
