extends CharacterBody2D

@export_range(100.0,1000.0,10) var speed:float =300.0
var direction:Vector2=Vector2(0,0)
var score:int =0
var is_alive:bool =true
var screen_size:Vector2
const HALF_SIZE=20.0


func _ready():
	screen_size=get_viewport_rect().size
func _physics_process(_delta):
	direction=Input.get_vector("move_left", "move_right", "move_up","move_down")
	velocity=direction*speed
	move_and_slide()
	position.x = clamp(position.x, HALF_SIZE, screen_size.x - HALF_SIZE)
	position.y = clamp(position.y, HALF_SIZE, screen_size.y - HALF_SIZE)
