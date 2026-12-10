extends Node


signal scoreChanged
var score: int = 0:
	set(value):
		if value == score:
			return
		score = value
		scoreChanged.emit(score)