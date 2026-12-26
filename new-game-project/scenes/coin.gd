extends Area2D

signal collected(points:int)

func _physics_process(_delta):
	pass

func _on_body_entered(body: Node2D):
	if(!body.is_in_group("player")):
		return
	collected.emit(10)
	queue_free()


func _on_lifetime_timer_timeout() -> void:
	queue_free()
