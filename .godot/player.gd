extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var anim = $AnimatedSprite2D
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED);
		
	if not is_on_floor():
		if velocity.y < 0:
			if anim.animation != "jump":
				anim.play("jump")
		else:
			if anim.animation != "fall" && velocity.y > 150:
				anim.play("fall")
				
	else:
		if direction == 0:
			if anim.animation != "idle":
				anim.play("idle") 
		else:
			if anim.animation != "walk":
				anim.play("walk")
			anim.flip_h = direction < 0
				
		
	move_and_slide()
