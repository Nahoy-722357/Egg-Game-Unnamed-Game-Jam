extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const EGG_JUMP : int = -500
@onready var chicken_sprite: AnimatedSprite2D = $ChickenSprite
@onready var egg_boost: Timer = $"Egg Boost"
@onready var boost_timer: Label = $"UI/Boost Timer"
	
func _ready() -> void:
	egg_boost.start()
	while true:
		await egg_boost.timeout
		velocity.y = EGG_JUMP
		print("BOOST")
		egg_boost.start()

		
func _physics_process(delta: float) -> void:
	if egg_boost.time_left > 0:
		boost_timer.text = "Next Egg: " + str(int(egg_boost.time_left))
		
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	var direction := Input.get_axis("Left", "Right")
	
	if is_on_floor():
		if direction > 0:
			chicken_sprite.flip_h = true
		elif direction < 0:
			chicken_sprite.flip_h = false
	else:
		chicken_sprite.play("Jump")
		
	if direction == 0:
		chicken_sprite.play("Idle")
	else:
		chicken_sprite.play("Walk")
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
