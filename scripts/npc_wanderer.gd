extends CharacterBody2D

@export var speed: int = 200
@export var wander_time: float = 2.0

var direction: Vector2 = Vector2.ZERO
var timer: float = 0.0

func _ready():
	pick_random_direction()

func _physics_process(delta: float) -> void:
	timer -= delta
	if timer <= 0:
		pick_random_direction()
	
	velocity = direction * speed
	
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		# If we hit something, pick a new direction immediately
		pick_random_direction(true)
	
	animation()

func pick_random_direction(exclude_current: bool = false):
	var dirs = [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN, Vector2.ZERO]
	if exclude_current and direction != Vector2.ZERO:
		dirs.erase(direction)
	
	direction = dirs[randi() % dirs.size()]
	timer = randf_range(1.0, wander_time)

func animation():
	if direction != Vector2.ZERO:
		$AnimatedSprite2D.play()
		$AnimatedSprite2D.flip_h = direction.x > 0
		if direction.x != 0:
			$AnimatedSprite2D.animation = "left"
		else:
			if direction.y < 0:
				$AnimatedSprite2D.animation = "up"
			elif direction.y > 0:
				$AnimatedSprite2D.animation = "down"
	else:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.frame = 0
