extends Node2D

func _ready():
	position = Vector2(576,324)
	if Global.won:
		$win.visible = true
		$lose.visible = false
	else:
		$win.visible = false
		$lose.visible = true
	scale = Vector2(0,0)
	while scale.x < 1:
		await get_tree().create_timer(get_process_delta_time()).timeout
		scale += Vector2(0.01,0.01)
		rotation_degrees += 7.2
	scale = Vector2(1,1)
	rotation_degrees = 0
	
	while true:
		await get_tree().create_timer(get_process_delta_time()).timeout
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			get_tree().paused = false
			get_tree().reload_current_scene()
			break
