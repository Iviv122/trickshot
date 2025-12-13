extends CharacterBody2D
class_name CharacterMovement

@export var player_shooter : PlayerShooter

@export var speed: float = 200

@export var damage_dur = 0.2
@export var damage_force = 120


func is_enemy(other: Node2D) -> void:
	if other is Enemy:
		damage(other)

func damage(other: Enemy) -> void:
	other.damage()

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Vector2.ZERO
	if Input.is_action_pressed("w"):
		dir += Vector2.UP
	if Input.is_action_pressed("d"):
		dir += Vector2.RIGHT
	if Input.is_action_pressed("a"):
		dir += Vector2.LEFT
	if Input.is_action_pressed("s"):
		dir += Vector2.DOWN

	velocity = dir.normalized() * speed 
	
	var collision := move_and_collide(velocity * delta)
	if collision:
		is_enemy(collision.get_collider())
		velocity = velocity.slide(collision.get_normal())
	
	move_and_slide()
