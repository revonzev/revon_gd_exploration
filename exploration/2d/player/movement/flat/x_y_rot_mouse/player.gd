extends CharacterBody2D


@export var speed = 300
@export var rotation_speed = 1.5


func _physics_process(_delta: float) -> void:
	var movement_direction: float = Input.get_axis(&"move_down", &"move_up")

	look_at(get_global_mouse_position())
	velocity = transform.x * movement_direction * speed

	move_and_slide()
