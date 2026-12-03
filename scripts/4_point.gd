extends Area2D

func _on_body_entered(body: Node2D) -> void:
		if body.is_in_group("player"):
			$"../coinSound2".play()
			Global.points += 4
			queue_free()
