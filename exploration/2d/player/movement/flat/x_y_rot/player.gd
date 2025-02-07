extends CharacterBody2D


@export var speed = 300
@export var rotation_speed = 1.5


func _physics_process(delta: float) -> void:
	var rotation_direction: float = Input.get_axis(&"move_left", &"move_right")
	var movement_direction: float = Input.get_axis(&"move_down", &"move_up")

	velocity = transform.x * movement_direction * speed
	rotation += rotation_direction * rotation_speed * delta

	move_and_slide()
