extends CharacterBody2D

signal lasersAppeared

var laserDamage = 40
var bossCollisionDamage = 10
var ballDamage = 20
var playerBossDamage = 50

var insideLasers = false
var jumps = 0
var canSlam = false
var insideGround = false
var xVel = 0
var yVel = 0
var drag = 0.96
var gravity = 0.5

var playerSpeed = 0.6
var bounceStrength = 16.5
var wallBounceStrength = 20
var jumpStrength = 14
var slamStrength = 50
var releasedJump = true
var releasedSlam = true
var hasPressedFreeze = false

func _ready():
	Global.gameEnd.connect(on_game_end)
	Global.health = Global.bossfightMaxHealth
	lasersAppeared.connect(on_lasers_appeared)
	if Global.canRegen:
		while true:
			await get_tree().create_timer(0.4).timeout
			if Global.health < Global.bossfightMaxHealth:
				Global.health += 1

func _physics_process(delta):
	yVel += gravity
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		xVel -= playerSpeed
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		xVel += playerSpeed
	if (Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP)) and jumps < 1 and releasedJump and Global.canDoubleJump:
		$"../wooshSound".play()
		yVel = jumpStrength * -1
		jumps += 1
		releasedJump = false
	if (Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) and canSlam and not insideGround and releasedSlam and Global.canSlam and Global.slamCooldownTimer < 0:
		$"../wooshSound".play()
		yVel = slamStrength
		canSlam = false
		releasedSlam = false
		Global.slamCooldownTimer = Global.slamCooldown
	if Input.is_key_pressed(KEY_E) and Global.canFreeze and not insideGround and not hasPressedFreeze and Global.freezeCooldownTimer < 0:
		$"../freezeSound".play()
	if Input.is_key_pressed(KEY_E) and Global.canFreeze and not insideGround and Global.freezeCooldownTimer < 0:
		if Global.freezeTimer > 0:
			Global.playerFrozen = true
			Global.freezeTimer -= delta
			xVel = 0
			yVel = 0
			hasPressedFreeze = true
		else:
			Global.playerFrozen = false
			Global.freezeCooldownTimer = Global.freezeCooldown
	if not Input.is_key_pressed(KEY_W) and not Input.is_key_pressed(KEY_UP):
		releasedJump = true
	if not Input.is_key_pressed(KEY_S) and not Input.is_key_pressed(KEY_DOWN):
		releasedSlam = true
	if not Input.is_key_pressed(KEY_E):
		Global.freezeTimer = Global.freezeDuration
		Global.playerFrozen = false
		if hasPressedFreeze:
			hasPressedFreeze = false
			if Global.freezeCooldownTimer < 0:
				Global.freezeCooldownTimer = Global.freezeCooldown
		
	xVel *= drag 
	
	var velocity = Vector2(xVel,yVel)
	rotation += xVel * 0.02
	position += velocity

func _on_trampoline_body_entered(body: Node2D) -> void:
	$"../bounceSound".play()
	yVel = bounceStrength * -1
	insideGround = true
func _on_trampoline_body_exited(body: Node2D) -> void:
	insideGround = false
	canSlam = true
	jumps = 0
func _on_left_wall_body_entered(body: Node2D) -> void:
	$"../bounceSound2".play()
	xVel = wallBounceStrength
	insideGround = true
func _on_left_wall_body_exited(body: Node2D) -> void:
	insideGround = false
func _on_right_wall_body_entered(body: Node2D) -> void:
	$"../bounceSound2".play()
	xVel = wallBounceStrength * -1
	insideGround = true
func _on_right_wall_body_exited(body: Node2D) -> void:
	insideGround = false
func _on_lasers_body_entered(body: Node2D) -> void:
	insideLasers = true
	check_laser_collision()
func _on_boss_body_entered(body: Node2D) -> void:
	if Global.bossVulnerable:
		canSlam = true
		yVel = jumpStrength * -1
		Global.bossHealth -= playerBossDamage
		$"../Boss".boss_damaged()
	else:
		Global.health -= bossCollisionDamage
		$"../damageOverlay".damage_taken()
func _on_lasers_body_exited(body: Node2D) -> void:
	insideLasers = false
func check_laser_collision():
	if Global.canDieFromLasers and insideLasers:
		Global.health -= laserDamage
		$"../damageOverlay".damage_taken()
func on_lasers_appeared():
	check_laser_collision()
func _on_bossfight_ball_body_entered(body: Node2D) -> void:
	Global.health -= ballDamage
	$"../damageOverlay".damage_taken()

func on_game_end():
	set_physics_process(false)
	var i = 1.0
	while i >= 0:
		await get_tree().create_timer(0.05).timeout
		modulate = Color(1,1,1,i)
		i -= 0.1

func _process(delta):
	if Global.playerSprite == 1:
		$player1.visible = true
		$player2.visible = false
		$player3.visible = false
		$player4.visible = false
		$player5.visible = false
	elif Global.playerSprite == 2:
		$player1.visible = false
		$player2.visible = true
		$player3.visible = false
		$player4.visible = false
		$player5.visible = false
	elif Global.playerSprite == 3:
		$player1.visible = false
		$player2.visible = false
		$player3.visible = true
		$player4.visible = false
		$player5.visible = false
	elif Global.playerSprite == 4:
		$player1.visible = false
		$player2.visible = false
		$player3.visible = false
		$player4.visible = true
		$player5.visible = false
	elif Global.playerSprite == 5:
		$player1.visible = false
		$player2.visible = false
		$player3.visible = false
		$player4.visible = false
		$player5.visible = true
