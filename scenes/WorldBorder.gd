extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node2D):
	if body.get_name() == "Player":
		body.global_position = Vector2(51, 510)
		body.velocity = Vector2.ZERO
