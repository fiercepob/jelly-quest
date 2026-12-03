extends Area2D

func _on_body_entered(body: Node2D) -> void:
		if body.is_in_group("player"):
			$"../coinSound".play()
			Global.points += 1
			queue_free()
