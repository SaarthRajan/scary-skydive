extends Node

# ----------------
# Global Constants
# ----------------

const BASE_SCROLL_SPEED: float = 200.0
const MAX_SCROLL_SPEED: float = 480.0
const SPEED_PER_POINT: float = 0.2
const POINT_PER_SECOND: int = 10

# Each attack lasts 1 second and has a 
# 3 second cooldown
const ATTACK_DURATION: float = 1.0
const ATTACK_COOLDOWN: float = 3.0

# ----------------
# Global Variables
# ----------------

var score: int = 0
var high_score: int = 0
var _time_score: float = 0.0 # private var
var scroll_speed: float = BASE_SCROLL_SPEED

# --------------
# Global Signals
# --------------
signal attack_started # used by player and hud

# -----------
# Score Logic
# -----------

func _process(delta: float) -> void:
	_time_score += POINT_PER_SECOND * delta
	if _time_score >= 1.0:
		var whole_number_score: int = int(_time_score)
		_time_score -= whole_number_score
		add_score(whole_number_score)

func add_score(points: int) -> void:
	score += points
	scroll_speed = minf(BASE_SCROLL_SPEED + (score * SPEED_PER_POINT), MAX_SCROLL_SPEED)
	

# ----------------
# When Game Resets
# ----------------
func reset() -> void:
	
	# re-initialize variables on game reset
	scroll_speed = BASE_SCROLL_SPEED
	high_score = maxi(high_score, score)
	score = 0
	_time_score = 0.0

func _ready() -> void:
	pass
