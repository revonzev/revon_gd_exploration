extends Area2D


var tile_size = 64
var animation_speed = 3
var is_moving = false


func _ready() -> void:
	snap_to_grid()


func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down")
	
	if is_moving: return
	if check_collision(direction): return
	move(direction)

func move(direction: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(
		self,
		"position",
		position + direction * tile_size,
		1.0/animation_speed
	).set_trans(Tween.TRANS_SINE)
	is_moving = true
	await tween.finished
	is_moving = false


func check_collision(direction) -> bool:
	%RayCast2D.target_position = direction * tile_size
	%RayCast2D.force_raycast_update()
	return %RayCast2D.is_colliding()


func snap_to_grid() -> void:
	position = position.snapped(Vector2.ONE * tile_size)
	position += Vector2.ONE * tile_size/2
