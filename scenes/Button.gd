extends Area2D

var pressable = true

func _on_body_entered(body: Node2D):
	if pressable and body.get_name() == "Player":
		var obstacle = get_tree().current_scene.get_node("Spike")
		var collision = get_tree().current_scene.get_node("Spike/CollisionShape2D")
		obstacle.visible = false
		collision.set_deferred("disabled", true)
		pressable = false
		$AudioStreamPlayer2D.play()
		$AnimatedSprite2D.play("pressed")
