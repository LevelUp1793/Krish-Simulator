extends StaticBody2D

@onready var krish = $"../krish"

@onready var deathTimer = $Timer

const BULLET_SPEED = 1000.0

var currentDirBullet
var foreverDirBullet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	foreverDirBullet = currentDirBullet


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += BULLET_SPEED * foreverDirBullet * delta



func _on_timer_timeout() -> void:
	queue_free()
