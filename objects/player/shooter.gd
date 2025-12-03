extends Node2D
class_name PlayerShooter 

@export var bullet_prefab : PackedScene
@export var cam : Camera2D
var mpos : Vector2



func _input(event: InputEvent) -> void:
    if event.is_action_pressed("shoot"):
        shoot()

func shoot() -> void:
    var b : PlayerBullet = bullet_prefab.instantiate()
    b.camera = cam
    b.global_position = global_position
    var d = (mpos-global_position).normalized() 

    b.set_dir(d)
    

    get_tree().current_scene.add_child(b)

func _process(_delta: float):
    mpos = get_global_mouse_position()

