extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -300.0

@onready var animated_sprite = $AnimatedSprite2D

var facing_right: bool = true

func _physics_process(delta: float) -> void:
	# Gravidade
	if not is_on_floor():
		velocity += get_gravity() * delta

	# 🔹 Movimento automático para a direita
	velocity.x = SPEED
	animated_sprite.play("walk")
	animated_sprite.flip_h = true  # false = virado para direita

	move_and_slide()
