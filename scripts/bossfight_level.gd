extends Node2D

var death_victory_screen_scene = preload("res://death_victory_screen.tscn")

func _ready():
	Global.gameEnd.connect(on_game_end)
	Global.freezeCooldownTimer = 0
	Global.slamCooldownTimer = 0

func _process(delta):
	Global.time += delta
	if Global.slamCooldownTimer > -1:
		Global.slamCooldownTimer -= delta
	if Global.freezeCooldownTimer > -1:
		Global.freezeCooldownTimer -= delta
	
	if Global.health < 1:
		Global.won = false
		Global.gameEnd.emit()
		get_tree().paused = true
	if Global.bossHealth < 1:
		Global.won = true
		Global.gameEnd.emit()
		get_tree().paused = true

func on_game_end():
	var death_victory_screen = death_victory_screen_scene.instantiate()
	$"..".add_child(death_victory_screen)
	$gameGUI.queue_free()
	if Global.won:
		$winSound.play()
	else:
		$loseSound.play()
	await get_tree().create_timer(20).timeout
	queue_free()
