extends CanvasLayer

# -----------------
# HUD Score Updater
# -----------------

func _process(_delta: float) -> void:
	
	# pad zero adds 0s to the front of the score
	$ScoreValue.text = str(Global.score).pad_zeros(6)
	$HighScoreValue.text = str(Global.high_score).pad_zeros(6)

func _ready() -> void:
	$AttackBar.value = 100.0 # init
	Global.attack_started.connect(_on_attack_started)

func _on_attack_started() -> void:
	# this func is private as it is only for the hud attack display
	
	# tween is used to smoothly animate the attack bar
	var tween = create_tween()
	tween.tween_property($AttackBar, "value", 0, Global.ATTACK_DURATION)
	tween.tween_property($AttackBar, "value", 100, Global.ATTACK_COOLDOWN)
