extends CharacterBody2D


# CONSTANTS

const HORIZONTAL_SPEED: float = 80.0

# The below are when the object spawned is freed ie. after it leaves the screen
const HORIZONTAL_FREE_L: int = -64
const HORIZONTAL_FREE_R: int = 704 # 640 + 64 
const VERTICAL_FREE: int = -64

# VARIABLES

var direction: int = 1 # 1 for right, -1 for left


# MOVEMENT AND COLLISION LOGIC

func _physics_process(_delta: float) -> void:
	velocity = Vector2(
		HORIZONTAL_SPEED * direction,
		- Global.scroll_speed
	)
	
	move_and_slide()
	
	# if player collides and is not attacking
	for i in get_slide_collision_count():
		var collider: Node = get_slide_collision(i).get_collider()
		if collider and collider.is_in_group("player"):
			collider.die() # ded lol
			return
	
	# if it leaves the screen, free it
	if (position.x < HORIZONTAL_FREE_L 
	or position.x > HORIZONTAL_FREE_R 
	or position.y < VERTICAL_FREE):
		queue_free()

func _ready() -> void:
	# init - choose random direction and animate
	direction = [1, -1].pick_random()
	$AnimatedSprite2D.flip_h = direction < 0
	$AnimatedSprite2D.play("flying")
	# Hear the sound before the bird comes
	$AudioStreamPlayer2D.play()
