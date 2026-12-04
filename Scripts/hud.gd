extends CanvasLayer

# HUD SCORE UPDATER

func _process(_delta: float) -> void:
	
	# pad zero adds 0s to the front of the score
	$ScoreValue.text = str(Global.score).pad_zeros(6)
	$HighScoreValue.text = str(Global.high_score).pad_zeros(6)

func _ready() -> void:
	$AttackBar.value = 100.0 # init teh Attack Bar
	
	# connect the global signals to functions
	Global.attack_started.connect(_on_attack_started)
	Global.bonus_scored.connect(_on_bonus_scored)

func _on_attack_started() -> void:
	# this func is private as it is only for the hud attack display
	
	# tween is used to smoothly animate the attack bar
	var tween: Tween = create_tween()
	tween.tween_property($AttackBar, "value", 0, Global.ATTACK_DURATION)
	tween.tween_property($AttackBar, "value", 100, Global.ATTACK_COOLDOWN)

func _on_bonus_scored(points: int) -> void:
	$BonusPoints.text = " +%d" % points
	
	# modulate alpha is transparency - to show the bonus points
	$BonusPoints.modulate.a = 1.0
	$BonusPoints.visible = true
	
	# transitions from visible to invisible in 1 second smoothly
	create_tween().tween_property($BonusPoints, "modulate:a", 0.0, 1)
