extends CharacterBody2D

signal jogador_caiu

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
var atacando = false

func _physics_process(delta: float) -> void:
	if position.y > 1500:
		emit_signal("jogador_caiu")
		
	if atacando == false:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

		
		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			if is_on_floor():
				$AnimatedSprite2D.play("caminhar")
			$AnimatedSprite2D.flip_h = (direction < 0)
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if is_on_floor():
				$AnimatedSprite2D.play("default")

	# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			$AnimatedSprite2D.play("pular")
			
		if Input.is_action_just_pressed("atacar") and is_on_floor():
			$AnimatedSprite2D.play("atacar")
			atacando = true
		
		
		
		
	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	atacando = false
	
