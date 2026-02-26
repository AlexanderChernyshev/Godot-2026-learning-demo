extends CharacterBody2D

@export var speed: float = 500.0
@export var jump_velocity: float = -800.0
@export var gravity_scale: float = 1.0 # Multiplier for the project's default gravity

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity") * gravity_scale

func _physics_process(delta: float) -> void:
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# Get horizontal input direction
	var direction: float = Input.get_axis("ui_left", "ui_right")

	# Apply horizontal movement
	if direction != 0:
		velocity.x = direction * speed
	else:
		# Optional: Add acceleration/friction for smoother movement
		# velocity.x = move_toward(velocity.x, 0, speed * delta * friction_amount)
		velocity.x = 0
		
	# Move the character
	move_and_slide()
