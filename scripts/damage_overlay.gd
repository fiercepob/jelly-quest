extends Sprite2D

func damage_taken():
	$"../oofSound".play()
	visible = true
	var i = 0.4
	while i > 0:
		await get_tree().create_timer(get_process_delta_time()).timeout
		i -= 0.02
		modulate = Color(1,0,0,i)
	visible = false
