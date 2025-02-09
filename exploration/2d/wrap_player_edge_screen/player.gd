extends "res://exploration/2d/player/movement/flat/x_y/player.gd"


@export var start_wrap_marker: Marker2D
@export var end_wrap_marker: Marker2D

@onready var wrap_size: Vector2 = Vector2(
	end_wrap_marker.position.x - start_wrap_marker.position.x,
	end_wrap_marker.position.y - start_wrap_marker.position.y,
)


func _physics_process(_delta: float) -> void:
	wrap_off_screen()
	super._physics_process(_delta)


func wrap_off_screen() -> void:
	position.x = wrapf(position.x, 0, wrap_size.x)
	position.y = wrapf(position.y, 0, wrap_size.y)
