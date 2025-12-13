extends CharacterBody2D
class_name Enemy

@export var target : Node2D
@export var speed : float 
@export var health : float 
@export var points : int


func _process(delta : float):
	global_position += (target.global_position-global_position).normalized()*delta*speed

func die() -> void:
	
	PointsInstance.score += points
	queue_free()

func damage() -> void:
	health -= 1
	if health <=0:
		die()
