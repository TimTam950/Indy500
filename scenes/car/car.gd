class_name Car extends CharacterBody2D

@export var speed := 900.0
@export var acceleration := 10.0
@export var rotation_speed = 5.0
@export var deceleration := 10.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group(Constants.group_names.car)

	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("accelerate"):
		move(speed, delta)
	elif Input.is_action_pressed("break"):
		move(speed / 5, delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, deceleration)
	move_and_slide()
	
func move(speed: float, delta: float) -> void:
	var move_input = Input.get_axis("break", "accelerate")
	var rotation_direction = Input.get_axis("left", "right")
	rotation += rotation_direction * rotation_speed * delta
	velocity = velocity.move_toward(transform.x * move_input * speed, acceleration)
