extends Node


signal scoreChanged(amount)
var score: int = 0:
	set(value):
		print(value)
		if value == score:
			return
		score = value
		scoreChanged.emit(score)