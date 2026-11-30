extends CanvasLayer

func _ready():
	visible = true

func _process(delta):
	$LevelDisplay.text = "Level: " + str(Global.level) + "/10"
	$PointsDisplay.text = "Points: " + str(Global.points)
	
	if Global.slamCooldownTimer > 0:
		$SlamCooldown.visible = true
		$SlamCooldown/Label.text = str(snapped(Global.slamCooldownTimer,0.1))
	else:
		$SlamCooldown.visible = false
	
	if Global.freezeCooldownTimer > 0:
		$FreezeCooldown.visible = true
		$FreezeCooldown/Label.text = str(snapped(Global.freezeCooldownTimer,0.1))
	else:
		$FreezeCooldown.visible = false
		
	if Global.level == 10:
		$PointsDisplay.visible = false
		$playerHealth.visible = true
		$playerHealth/Label.text = str(Global.health)
		$playerHealth.position = $"../Player".position + Vector2(0,-50)
		if Global.health > (Global.bossfightMaxHealth / 4) * 3:
			$playerHealth.modulate = Color(0.0, 1.0, 0.0, 1.0)
		elif Global.health > (Global.bossfightMaxHealth / 4) * 2:
			$playerHealth.modulate = Color(1.0, 0.902, 0.0, 1.0)
		elif Global.health > (Global.bossfightMaxHealth / 4):
			$playerHealth.modulate = Color(1.0, 0.471, 0.0, 1.0)
		else:
			$playerHealth.modulate = Color(1.0, 0.0, 0.0, 1.0)
		
		if Global.health < 100:
			$playerHealth/Label.position.x = -53
		else:
			$playerHealth/Label.position.x = -74
	else:
		$playerHealth.visible = false
	
	if Global.canDoubleJump:
		$dbjumpAbilityIndicator.visible = true
	else:
		$dbjumpAbilityIndicator.visible = false
	if Global.canSlam:
		$slamAbilityIndicator.visible = true
	else:
		$slamAbilityIndicator.visible = false
	if Global.canFreeze:
		$freezeAbilityIndicator.visible = true
	else:
		$freezeAbilityIndicator.visible = false
	if Global.canRegen:
		$regenAbilityIndicator.visible = true
	else:
		$regenAbilityIndicator.visible = false
