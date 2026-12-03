extends CharacterBody2D

# ---------
# Constants
# --------- 

# Physics for the player's movement
const MAX_SPEED: float = 200.0
const ACCELERATION: float = 20.0
const FRICTION: float = 10.0
const POSITION_LIMIT_L: float = 32.0
const POSITION_LIMIT_R: float = 608.0

# ---------
# Variables
# ---------

# attack variables
var is_attacking: bool = false
var can_attack: bool = true

# -------------------------
# Movement and Player Logic
# -------------------------

func _physics_process(delta: float) -> void:
	
	var input: Vector2 = Vector2(
		Input.get_action_strength("Move Right") - Input.get_action_strength("Move Left"),
		0
	).normalized()
	
	# Move Animation
	if is_attacking:
		input = Vector2.ZERO
	elif input:
		$AnimatedSprite2D.play("left" if input.x < 0 else "right")
	
	var lerp_weight: float = delta * (ACCELERATION if input else FRICTION)
	
	# We are using the current speed to ensure that the player's 
	# speed matches the speed of the game to keep things fair 
	var current_speed: float = MAX_SPEED * (Global.scroll_speed / Global.BASE_SCROLL_SPEED)
	
	velocity = lerp(velocity, input * current_speed, lerp_weight)
	
	move_and_slide()
	
	# limit the position since i removed the collisions
	position.x = clampf(position.x, POSITION_LIMIT_L, POSITION_LIMIT_R)
	
	if is_attacking and $AttackRayCast.is_colliding():
		var target: Node = $AttackRayCast.get_collider()
		if target:
			if target.is_in_group("cloud"):
				$SwordSFX.play()
				target.queue_free() # no points if you attack a cloud
			elif target.is_in_group("bird"):
				$SwordSFX.play()
				Global.add_score(50)
				target.queue_free()
			elif target.is_in_group("plane"):
				die()
	
	if Input.is_action_just_pressed("Attack") and can_attack:
		attack()

# ------------
# Attack Logic
# ------------ 

func attack() -> void:
	
	can_attack = false
	is_attacking = true
	$AnimatedSprite2D.play("attack")
	Global.attack_started.emit()
	
	# Player attacks for ATTACK_DURATION
	await get_tree().create_timer(Global.ATTACK_DURATION).timeout
	is_attacking = false
	$AnimatedSprite2D.play("right")
	
	# Player can attack again after ATTACK_COOLDOWN
	await get_tree().create_timer(Global.ATTACK_COOLDOWN).timeout
	can_attack = true

# -----------
# Death logic
# -----------
func die() -> void:
	Global.game_over()
	get_tree().change_scene_to_file.call_deferred("res://Scenes/end_screen.tscn")

func _ready() -> void:
	# so it doesnt check collision with player itself
	$AttackRayCast.add_exception(self)
