extends Node

signal roundStart
signal roundEnd
signal gameEnd

var level = 10 # thing
var points = 0
var gameRunning = false
var canRegen = true # thing
var playerSprite = 1
var time = 0
var warningHeatInterval = 0.7
var health = 0
var bossHealth = 1000 # thing

var pointSpawnRate = 2
var goldPointChance = 0
var freezeDuration = 1000 # thing
var bossfightMaxHealth = 100
var won = false

var canDoubleJump = true # thing
var canSlam = true # thing
var canFreeze = true # thing
var freezeTimer = 0.0
var playerFrozen = false
var canDieFromLasers = false
var canDieFromWave = false
var canDieFromFloatingBall = false
var bossVulnerable = false

var freezeCooldown = 3
var slamCooldown = 3
var freezeCooldownTimer = 0.0
var slamCooldownTimer = 0.0


func reload_game():
	level = 1
	points = 10000
	gameRunning = false
	canRegen = false
	playerSprite = 1
	time = 0
	warningHeatInterval = 0.7
	health = 0
	bossHealth = 1000

	pointSpawnRate = 2
	goldPointChance = 0
	freezeDuration = 1
	bossfightMaxHealth = 100
	won = false

	canDoubleJump = false
	canSlam = false
	canFreeze = false
	freezeTimer = 0.0
	playerFrozen = false
	canDieFromLasers = false
	canDieFromWave = false
	canDieFromFloatingBall = false
	bossVulnerable = false
	
	freezeCooldown = 3
	slamCooldown = 3
	freezeCooldownTimer = 0.0
	slamCooldownTimer = 0.0
