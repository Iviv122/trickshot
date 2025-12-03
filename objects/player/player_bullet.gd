extends Area2D
class_name PlayerBullet

@export var ray_length: float
@export var speed: float
@export var speed_lose: float

var camera: Camera2D
var dir: Vector2
var r: RayCast2D
var tween : Tween 

var bounced : bool = false

func set_dir(n_dir: Vector2, n_speed: float = speed) -> void:
	dir = n_dir
	speed = n_speed
	rotation = dir.angle()

	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(self,'speed',0,speed_lose).set_trans(Tween.TRANS_QUART)


func is_collide() -> void:
	var space_state = get_world_2d().direct_space_state

	var query = PhysicsRayQueryParameters2D.create(global_position, global_position + dir * ray_length)
	var result = space_state.intersect_ray(query)


	if result:

		dir = dir.bounce(result.normal)
		bounced = true

func _process(delta: float):
	is_collide()


	rotation = dir.angle()
	global_position += dir * speed * delta
