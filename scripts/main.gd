extends Node2D

var game_level_scene = preload("res://game_level.tscn")
var bossfight_level_scene = preload("res://bossfight_level.tscn")
var shop_scene = preload("res://shop.tscn")

func _ready():
	Global.reload_game()
	Global.roundStart.connect(round_start)
	Global.roundEnd.connect(round_end)
	Global.gameEnd.connect(game_end)
	$shopLoop.play()

func round_start():
	Global.gameRunning = true
	var game_level
	if Global.level == 10:
		game_level = bossfight_level_scene.instantiate()
	else:
		game_level = game_level_scene.instantiate()
	add_child(game_level)
	if $shopLoop.playing:
		$shopLoop.stop()
	if Global.level == 10:
		$bossfightLoop.play()
	else:
		$gameLoop.play()

func game_end():
	if $bossfightLoop.playing:
		$bossfightLoop.stop()

func round_end():
	Global.gameRunning = false
	await get_tree().create_timer(1).timeout
	if Global.level == 1:
		var shop = shop_scene.instantiate()
		add_child(shop)
	if $gameLoop.playing:
		$gameLoop.stop()
	$shopLoop.play()
