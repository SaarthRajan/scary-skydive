extends Area2D

# CONSTANTS

const HORIZONTAL_SPEED: float = 80.0

# The below are when the object spawned is freed ie. after it leaves the screen
const HORIZONTAL_FREE_L: int = -64
const HORIZONTAL_FREE_R: int = 704 # 640 + 64 
const VERTICAL_FREE: int = -64

# VARIABLES

var direction: int = 1 # 1 for right, -1 for left

func _physics_process(delta: float) -> void:
	
	# Movement of Area2D
	position.x += HORIZONTAL_SPEED * direction * delta
	position.y -= Global.scroll_speed * delta
	
	# free it if it leaves the screen
	if (position.x < HORIZONTAL_FREE_L 
	or position.x > HORIZONTAL_FREE_R 
	or position.y < VERTICAL_FREE):
		queue_free()

func _ready() -> void:
	direction = [1, -1].pick_random()
	$AnimatedSprite2D.play("default")
	$AnimatedSprite2D.flip_h = direction < 0
	
	# signal that a body entered the area
	body_entered.connect(_on_body_entered)
	
	# Hear the sound before the plane comes
	$AudioStreamPlayer2D.play(1.0)
	await get_tree().create_timer(3.0).timeout
	$AudioStreamPlayer2D.stop()

func _on_body_entered(body: Node) -> void:
	# if you hit a plane take a wild guess what happens
	if body.is_in_group("player"):
		body.die()
