extends Area2D


@onready var game_mananger: Node = %GameMananger


func _on_body_entered(body: Node2D) -> void:
	print("FINALLY!")
	queue_free()
	game_mananger.add_point()
	
