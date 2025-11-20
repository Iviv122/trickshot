extends Area2D
class_name CharacterMovement

@export var speed: float = 200


func _process(delta: float) -> void:
	var dir: Vector2 = Vector2.ZERO

	if Input.is_action_pressed("w"):
		dir += Vector2.UP
	if Input.is_action_pressed("d"):
		dir += Vector2.RIGHT
	if Input.is_action_pressed("a"):
		dir += Vector2.LEFT
	if Input.is_action_pressed("s"):
		dir += Vector2.DOWN

	dir = dir.normalized()

	global_position += dir * speed * delta
