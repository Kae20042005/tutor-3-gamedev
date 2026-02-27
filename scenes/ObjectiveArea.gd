extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var label = get_tree().current_scene.get_node("Label")
	label.text = "Gunakan movement key untuk pergerakan"
	label.visible = true
	
	await get_tree().create_timer(1.0).timeout
	label.text = "REACH PACIL !!!"
	
	await get_tree().create_timer(1.0).timeout
	label.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body: CharacterBody2D):
	var label = get_tree().current_scene.get_node("Label")
	label.text = "YOU WIN !!!"
	label.visible = true
