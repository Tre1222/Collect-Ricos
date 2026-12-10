extends Node2D


@export var amount_of_ricos: int = 0
@export var rico_scene: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnRicos(amount_of_ricos)



func spawnRicos(amount):
	if rico_scene == null:
		print("rico scene is null!")
		return

	for i in range(amount):
		var rico: Node2D = rico_scene.instantiate()
		
		rico.global_position = Vector2(randi_range(0,600), randi_range(0,600))
		
		add_child(rico)
	