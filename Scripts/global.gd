extends Node

# GLOBAL CONSTANTS

const BASE_SCROLL_SPEED: float = 200.0
const MAX_SCROLL_SPEED: float = 480.0
const SPEED_PER_POINT: float = 0.2
const POINT_PER_SECOND: int = 10

# Each attack lasts 1 second and has a 
# 3 second cooldown
const ATTACK_DURATION: float = 1.0
const ATTACK_COOLDOWN: float = 3.0

# to save the high score
const SAVE_PATH: String = "user://highscore.cfg"

# GLOBAL VARIABLES

var score: int = 0
var high_score: int = 0
var _time_score: float = 0.0 # private var
var scroll_speed: float = BASE_SCROLL_SPEED
var is_game_over: bool = false

# Save File
var config: ConfigFile = ConfigFile.new()

# GLOBAL SIGNALS

@warning_ignore("unused_signal")
signal attack_started # used by player and hud
signal bonus_scored

# SCORE LOGIC

func _process(delta: float) -> void:
	
	if is_game_over:
		return
	
	# increment score with 1 (time score)
	_time_score += POINT_PER_SECOND * delta
	if _time_score >= 1.0:
		var whole_number_score: int = int(_time_score)
		_time_score -= whole_number_score
		add_score(whole_number_score)

# function that adds score and sets scroll speed ie. the obstacle speed. 
func add_score(points: int) -> void:
	score += points
	scroll_speed = minf(BASE_SCROLL_SPEED + (score * SPEED_PER_POINT), MAX_SCROLL_SPEED)
	# used to show bonus points highlighted
	if points > 1:
		bonus_scored.emit(points)

# game over :( save high score
func game_over() -> void:
	is_game_over = true
	high_score = maxi(high_score, score)
	save_high_score()
	# Note: will switch to end screen from the actual scene not global script

# reset the variables before the new game
func reset() -> void:
	is_game_over = false
	scroll_speed = BASE_SCROLL_SPEED
	score = 0
	_time_score = 0.0

# HIGH SCORE STORAGE

func save_high_score() -> void:
	config.set_value("game", "high_score", high_score)
	config.save(SAVE_PATH)

func load_high_score() -> void:
	if config.load(SAVE_PATH) == OK:
		high_score = config.get_value("game", "high_score", 0)

func _ready() -> void:
	load_high_score()
