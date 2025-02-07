extends CharacterBody2D


@export var speed = 300


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_down", &"move_up")
	velocity = direction * speed

	move_and_slide()
