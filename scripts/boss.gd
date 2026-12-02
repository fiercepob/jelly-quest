extends Area2D

var idle = true
var time = 0
var attack = 0
var attackInterval = 9
var attacksDone = 0
var bossVulnerableTime = 7

var bossfight_ball_scene = preload("res://bossfight_ball.tscn")

func ready_two():
	position = Vector2(582,68)
	while true:
		await get_tree().create_timer(get_process_delta_time()).timeout
		if idle:
			time += get_process_delta_time()
			var sinValue = (sin(time * 2) + 1.0) / 2.0
			position.x = lerp(532, 632 , sinValue)
			if int(round(time))%4 == 0 or int(round(time))%5 == 0:
				$default.visible = false
				$happy.visible = true
			else:
				$default.visible = true
				$happy.visible = false

func boss_vulnerable():
	idle = false
	position = Vector2(582,68)
	while position.y < 456:
		await get_tree().create_timer(get_process_delta_time()).timeout
		position.y += 13
	position.y = 456
	$default.visible = false
	$happy.visible = false
	$ohNo.visible = true
	rotation_degrees = randi_range(-30,30)
	modulate = Color(0.75,1,1,1)
	Global.bossVulnerable = true
	await get_tree().create_timer(bossVulnerableTime - 2).timeout
	Global.bossVulnerable = false
	$default.visible = true
	$happy.visible = false
	$ohNo.visible = false
	rotation_degrees = 0
	modulate = Color(1,1,1,1)
	while position.y > 68:
		await get_tree().create_timer(get_process_delta_time()).timeout
		position.y -= 13
	position.y = 68
	idle = true

func boss_damaged():
	position.y += 15
	modulate = Color(0.6,1,1,1)
	await get_tree().create_timer(0.1).timeout
	position.y -= 15
	modulate = Color(0.75,1,1,1)

func _ready():
	ready_two()
	await get_tree().create_timer(3).timeout
	while true:
		if attack >= 3:
			attack = 1
		else:
			attack += 1
		
		if attacksDone >= 3:
			attacksDone = 0
			boss_vulnerable()
			await get_tree().create_timer(bossVulnerableTime).timeout
		else:
			attacksDone += 1
		if attack == 1:
			laser_attack()
		elif attack == 2:
			initialise_bouncing_ball_attack()
			await get_tree().create_timer(3).timeout
		else:
			initialise_falling_ball_attack()
		
		await get_tree().create_timer(attackInterval).timeout

func initialise_bouncing_ball_attack():
	var i = 0
	while i <= 9:
		i += 1
		bouncing_ball_attack()
		await get_tree().create_timer(0.65).timeout
func initialise_falling_ball_attack():
	var i = 0
	while i <= 28:
		i += 1
		falling_ball_attack()
		await get_tree().create_timer(0.16).timeout

func laser_attack():
	var lasers = $"../lasers"
	lasers.visible = true
	$"../lasers/vertical".modulate = Color(1,0.2,0.2,0.25)
	$"../lasers/horizontal".modulate = Color(1,0.2,0.2,0.25)
	var i = 0
	while i < 2:
		i += get_process_delta_time()
		lasers.position = $"../Player".position
		await get_tree().create_timer(get_process_delta_time()).timeout
	i = 0.25
	while i < 1:
		await get_tree().create_timer(get_process_delta_time()).timeout
		i += 0.007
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
	var i = randf()
	if i > 0.5:
		bouncingBall.position = Vector2(randi_range(1200,1300),60)
	else:
		bouncingBall.position = Vector2(randi_range(-150,-50),60)
	$"..".add_child(bouncingBall)
	var yVel = 0
	bouncingBall.body_entered.connect($"../Player"._on_bossfight_ball_body_entered)
	while true:
		await get_tree().create_timer(get_process_delta_time()).timeout
		yVel += 0.2
		if bouncingBall.position.y > 465:
			bouncingBall.position.y = 465
			yVel = -12
		if i > 0.5:
			if bouncingBall.position.x < -62:
				bouncingBall.queue_free()
				break
		else:
			if bouncingBall.position.x > 1200:
				bouncingBall.queue_free()
				break
		if i > 0.5:
			bouncingBall.position += Vector2(-4,yVel)
			bouncingBall.rotation_degrees -= 4
		else:
			bouncingBall.position += Vector2(4,yVel)
			bouncingBall.rotation_degrees += 4

func falling_ball_attack():
	var fallingBall = bossfight_ball_scene.instantiate()
	fallingBall.position = Vector2(randi_range(50,1100),-50)
	fallingBall.rotation_degrees = randi_range(0,359)
	$"..".add_child(fallingBall)
	fallingBall.body_entered.connect($"../Player"._on_bossfight_ball_body_entered)
	var yVel = 3
	while true:
		await get_tree().create_timer(get_process_delta_time()).timeout
		yVel += 0.1
		if fallingBall.position.y > 697:
			fallingBall.queue_free()
			break
		fallingBall.position.y += yVel
