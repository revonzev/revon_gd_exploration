extends CharacterBody2D


@export var speed = 300.0
@export var jump_velocity = -400.0

var direction: int = 0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
	apply_animation()
	apply_flip()


func apply_animation() -> void:
	if not is_on_floor():
		%AnimatedSprite2D.play("jump")
	elif direction:
		%AnimatedSprite2D.play("walk")
	else:
		%AnimatedSprite2D.play("default")


func apply_flip() -> void:
	if direction < 0:
		%AnimatedSprite2D.flip_h = true
	elif direction > 0:
		%AnimatedSprite2D.flip_h = false
