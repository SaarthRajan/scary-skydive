extends Area2D

# ---------
# Constants
# ---------

# key is animation name, and value is the points associated
const CLOUD_POINTS: Dictionary = {
	"1": 10,
	"2": 20,
	"3": 30
}
# when the object spawned is freed ie. after it leaves the screen
const VERTICAL_FREE: int = -64

# ---------
# Variables
# ---------

var points: int = 10

# --------------
# Movement Logic
# --------------

func _physics_process(delta: float) -> void:
	position.y -= Global.scroll_speed * delta
	if position.y < VERTICAL_FREE:
		queue_free()

# ---------------------
# Choose cloud randomly
# ---------------------

func _ready() -> void:
	var animation: String = CLOUD_POINTS.keys().pick_random()
	points = CLOUD_POINTS[animation]
	$AnimatedSprite2D.play(animation)
	body_entered.connect(_on_body_entered)

# ----------
# Add Points
# ----------

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		visible = false
		if not body.is_attacking:
			
			# for the sfx to happen i made it invisible and disabled collision
			$CollisionShape2D.set_deferred("disabled", true)
			Global.add_score(points)
			$AudioStreamPlayer2D.play()
			await $AudioStreamPlayer2D.finished
			
		queue_free()
