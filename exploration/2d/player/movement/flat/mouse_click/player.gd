extends CharacterBody2D


@export var speed: float = 300.0
@export var rotation_speed: float = 1.5
@export var stop_distance: float = 10

@onready var target: Vector2 = position


func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"mouse_click_left"):
		target = get_global_mouse_position()


func _physics_process(_delta: float) -> void:
	velocity = position.direction_to(target) * speed

	if position.distance_to(target) > stop_distance:
		move_and_slide()
