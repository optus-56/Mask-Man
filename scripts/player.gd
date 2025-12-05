extends CharacterBody2D

const SPEED = 120.0
const JUMP_VELOCITY = -320.0
const ROLL_TIME = 0.5
const ROLL_SPEED = 150

var rolling = false
var roll_timer = 0.0
var facing_direction = 1

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
	
func _physics_process(delta: float) -> void:
	# Add gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor() and not rolling:
		velocity.y = JUMP_VELOCITY

	# Movement direction
	var direction := Input.get_axis("move_left", "move_right")

	# Flip sprite
	if direction > 0:
		facing_direction = 1
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		facing_direction = -1
		animated_sprite_2d.flip_h = true

	# Roll start
	if not rolling and Input.is_action_just_pressed("roll") and is_on_floor():
		rolling = true
		roll_timer = ROLL_TIME
		velocity.x = ROLL_SPEED * facing_direction

	# Roll logic
	if rolling:
		roll_timer -= delta

		if roll_timer <= 0:
			rolling = false

	else:
		# Only apply normal movement when NOT rolling
		if direction != 0:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	# Animation
	if is_on_floor():
		if rolling:
			animated_sprite_2d.play("roll")
		elif direction == 0:
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("jump")

	move_and_slide()
