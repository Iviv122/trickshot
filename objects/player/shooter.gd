extends Node2D
class_name PlayerShooter 

@export var bullet_prefab : PackedScene
@export var cam : Camera2D
@export var offset : float

@export var bullet_line : Line2D

var bullet_instance : Node2D

var mpos : Vector2

var charged = true

func _ready():
	bullet_line.add_point(global_position)
	bullet_line.add_point(global_position)

func charge() -> void:
	charged = true
func discharge() -> void:
	charged = false 


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		if charged:
			shoot()

func shoot() -> void:
	var b : PlayerBullet = bullet_prefab.instantiate()
	b.camera = cam
	b.global_position = global_position
	var d = (mpos-global_position).normalized() 

	b.global_position += d*offset

	b.set_dir(d)
	get_tree().current_scene.add_child(b)

	discharge()

	bullet_instance = b;

func _process(_delta: float):
	mpos = get_global_mouse_position()

	if bullet_instance:
		bullet_line.set_point_position(0,global_position)
		bullet_line.set_point_position(1,bullet_instance.global_position)
	else:
		bullet_line.set_point_position(0,global_position)
		bullet_line.set_point_position(1,global_position)
