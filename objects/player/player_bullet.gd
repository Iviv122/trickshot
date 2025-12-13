extends Area2D
class_name PlayerBullet

@export var ray_length: float
@export var speed: float
@export var speed_lose: float

@export var enemy_hit_effect : PackedScene
@export var bounce_effect : PackedScene

var init_speed : float

var camera: Camera2D
var dir: Vector2
var r: RayCast2D
var tween : Tween 

var bounced : bool = false

func _ready():
	body_entered.connect(on_enter)
	body_exited.connect(on_exit)

func on_exit(_other : Node2D) -> void:
	bounced = true

func on_enter(other: Node2D ) ->void:
	if bounced && speed > 0:
		if other is Enemy:
			other.damage()
			on_enemy_hit(other.global_position)

	if init_speed/10 >= speed && other is CharacterMovement:
		pick_up(other.player_shooter)


func pick_up(player_shooter : PlayerShooter) -> void:
	player_shooter.charge()	
	queue_free()

func pick_me_up() -> void:
	pass

func on_bounce() -> void:
	var ef : GPUParticles2D = bounce_effect.instantiate()
	ef.global_position = global_position

	ef.restart()

	get_tree().current_scene.add_child(ef)


func on_enemy_hit(enemy_pos : Vector2) -> void:
	var ef : GPUParticles2D = enemy_hit_effect.instantiate()
	ef.global_position = global_position
	ef.rotation = (enemy_pos-global_position).angle()

	speed = min(init_speed,init_speed/2+speed)
	shoot_anim()
	ef.restart()
	get_tree().current_scene.add_child(ef)

func set_dir(n_dir: Vector2, n_speed: float = speed) -> void:
	dir = n_dir
	global_position += dir
	speed = n_speed
	init_speed = speed
	rotation = dir.angle()

	shoot_anim()

func shoot_anim() -> void:
	if tween:
		tween.kill()

	tween = create_tween().set_parallel()
	tween.tween_property(self,'speed',0,speed_lose).set_trans(Tween.TRANS_QUART)
	
	scale = Vector2(1.4,1.4)
	
	tween.tween_property(self,'scale:x',1,speed_lose/2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self,'scale:y',1,speed_lose/2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)



func is_collide() -> void:
	var space_state = get_world_2d().direct_space_state

	var query = PhysicsRayQueryParameters2D.create(global_position, global_position + dir * ray_length)
	var result = space_state.intersect_ray(query)


	if result:

		dir = dir.bounce(result.normal)
		shoot_anim()
		on_bounce()

func _process(delta: float):
	if speed > 0:
		is_collide()


	rotation = dir.angle()
	global_position += dir * speed * delta
