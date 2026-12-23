extends CharacterBody2D


var SPEED = 130.0
const normal_speed = 130.0
const rolling_speed = 200.0
const JUMP_VELOCITY = -300.0
var rolling = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	
	if rolling == false:
		SPEED = normal_speed
		while rolling == true:
			_on_timer_timeout()
	
	if direction > 0 and Input.is_action_pressed("Roll") and rolling == false:
		animated_sprite_2d.flip_h = false
		animated_sprite_2d.play("roll")
		rolling = true
		SPEED = rolling_speed
		timer.start()
		
	elif direction < 0 and Input.is_action_pressed("Roll") and rolling == false:
		animated_sprite_2d.flip_h = true
		animated_sprite_2d.play("roll")
		rolling = true
		SPEED = rolling_speed
		timer.start()
		
	if rolling == false:
		if is_on_floor() == false:
			animated_sprite_2d.play("jump")
		elif direction > 0:
			animated_sprite_2d.flip_h = false
			animated_sprite_2d.play("run")
		elif direction < 0:
			animated_sprite_2d.flip_h = true
			animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("idle")
	


	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()




func _on_timer_timeout() -> void:
	rolling = false
	SPEED = normal_speed
