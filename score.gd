extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerData.scoreChanged.connect(updateLabel)
	updateLabel(PlayerData.score)

func updateLabel(amount):
	text = "SCORE: " + str(amount)