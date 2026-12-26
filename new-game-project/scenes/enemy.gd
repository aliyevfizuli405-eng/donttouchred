extends Area2D
signal player_hit

@export var speed:float = 150.0
var direction:Vector2 = Vector2.LEFT
var min_speed:float = 100.0
var max_speed:float=350.0
const HALF_SIZE=15.0
func _ready():
	speed=randf_range(min_speed,max_speed)
	print(name,"speed is"+str(speed))

func _physics_process(delta):
	position+=speed*direction*delta
	if(position.x<=-15):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if(body.is_in_group("player")):
		print("Game Over")
		player_hit.emit()
		

		
