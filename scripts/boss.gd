extends Area2D

var time = 0
var attack = 0
var attackInterval = 10
var bossfight_ball_scene = preload("res://bossfight_ball.tscn")

func _ready():
		position = Vector2(582,68)
		await get_tree().create_timer(3).timeout
		while true:
			if attack >= 3:
				attack = 1
			else:
				attack += 1
			if attack == 1:
				laser_attack()
			elif attack == 2:
				bouncing_ball_attack()
			else:
				falling_ball_attack()
			await get_tree().create_timer(attackInterval).timeout

func _process(delta):
	time += delta
	var sinValue = (sin(time * 2) + 1.0) / 2.0
	position.x = lerp(532, 632 , sinValue)

func laser_attack():
	var lasers = $"../lasers"
	lasers.visible = true
	var i = 0
	while i < 2:
		i += get_process_delta_time()
		lasers.position = $"../Player".position
		await get_tree().create_timer(get_process_delta_time()).timeout
	i = 0.25
	while i < 1:
		await get_tree().create_timer(get_process_delta_time()).timeout
		i += 0.01
		$"../lasers/vertical".modulate = Color(1,0.2,0.2,i)
		$"../lasers/horizontal".modulate = Color(1,0.2,0.2,i)
	Global.canDieFromLasers = true
	$"../Player".lasersAppeared.emit()
	$"../lasers/vertical".modulate = Color(0.6,0,0,1)
	$"../lasers/horizontal".modulate = Color(0.6,0,0,1)
	await get_tree().create_timer(2).timeout
	Global.canDieFromLasers = false
	i = 1
	while i > 0:
		await get_tree().create_timer(get_process_delta_time()).timeout
		i -= 0.05
		$"../lasers/vertical".modulate = Color(1,0.2,0.2,i)
		$"../lasers/horizontal".modulate = Color(1,0.2,0.2,i)
	lasers.visible = false

func bouncing_ball_attack():
	var bouncingBall = bossfight_ball_scene.instantiate()
	bouncingBall.position = Vector2(0,0)

func falling_ball_attack():
	pass
