extends Area2D
class_name PlayerBullet

#var camera : Camera2D
var dir : Vector2
var speed : float

func set_dir(n_dir : Vector2,n_speed : float) -> void:
    dir = n_dir
    speed = n_speed
    rotation = dir.angle()

func _process(delta : float):
    global_position += dir*speed*delta    