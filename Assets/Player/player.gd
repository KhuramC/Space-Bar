extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# 1. Get input direction for both axes (-1 to 1)
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# 2. Apply movement
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
	else:
		# Smoothly stop the player
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	# 3. Execute movement and handle collisions
	move_and_slide()
