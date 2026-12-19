extends CharacterBody2D



@onready var spriteImage = $Sprite2D


var bulletScene = preload("res://scenes/bullet.tscn")


const SPEED = 3500.0
const MAX_SPEED = 350.0
const DECELERATION = 2000.0
const JUMP_VELOCITY = -700.0
const GRAVITY = 1500.0

# 1 = Right, -1 = Left
var currentDir = 1


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	
	# jump
	if Input.is_action_just_pressed("w") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	#left
	if Input.is_action_pressed("a"):
		currentDir = -1
		if abs(velocity.x) < MAX_SPEED:
			velocity.x -= SPEED * delta
		else:
			velocity.x = -MAX_SPEED
	#right
	elif Input.is_action_pressed("d"):
		currentDir = 1
		if abs(velocity.x) < MAX_SPEED:
			velocity.x += SPEED * delta
		else:
			velocity.x = MAX_SPEED
	#deceleration/idle
	else:
		if velocity.x > 0:
			velocity.x -= DECELERATION * delta
		elif velocity.x < 0:
			velocity.x += DECELERATION * delta
		if abs(velocity.x) < 20 and abs(velocity.x) != 0:
			velocity.x = 0
	
	
	#shoot
	if Input.is_action_just_pressed("space"):
		var bullet = bulletScene.instantiate()
		add_collision_exception_with(bullet)
		bullet.currentDirBullet = currentDir
		
		add_child(bullet)
		
		bullet.position.x += 100 * currentDir
	
	#show facing direction
	if currentDir == 1:
		spriteImage.flip_h = false
	elif currentDir == -1:
		spriteImage.flip_h = true
	
	
	move_and_slide()
