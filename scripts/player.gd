extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const MAX_CHARGE = 200
const CHARGE_PER_SECOND = 60
var charge = 0
var speedMult = 1

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if Input.is_action_pressed("Charge") and  is_on_floor():
		charge += CHARGE_PER_SECOND*delta
		speedMult = 0
		if charge > MAX_CHARGE:
			charge = MAX_CHARGE
	else:
		speedMult = 1
		charge = 0
		
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY - charge
		charge = 0
	
	

		
	#Gets input directions which could be -1,0,1
	var direction := Input.get_axis("MoveLeft", "MoveRight")
	
	if direction > 0:
		animated_sprite.flip_h = false
	if direction < 0:
		animated_sprite.flip_h = true
	
	#play Animations
	if is_on_floor() and charge == 0:
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

	if direction:
		velocity.x = direction * SPEED * speedMult
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
