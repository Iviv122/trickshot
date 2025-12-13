extends Label
class_name PointsLabel

var score : int = 0

func update():
    text = "%010d" % score 

func _physics_process(_delta: float) -> void:
    if PointsInstance.score > score:
        score += 10

    update()