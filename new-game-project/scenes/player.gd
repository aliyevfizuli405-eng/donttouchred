extends CharacterBody2D

#Basic Mechanics
@export_range(100.0,1000.0,10) var speed:float =300.0
var direction:Vector2=Vector2(0,0)
var is_alive:bool =true
var screen_size:Vector2
const HALF_SIZE=20.0

#Adding Advanced Mechanics
@export var dash_speed:float=1000
var is_dashing:bool=false
var dash_direction:Vector2=Vector2.ZERO

func _ready():
	screen_size=get_viewport_rect().size
	
func _physics_process(_delta):
	direction=Input.get_vector("move_left", "move_right", "move_up","move_down")
	
	position.x = clamp(position.x, HALF_SIZE, screen_size.x - HALF_SIZE)
	position.y = clamp(position.y, HALF_SIZE, screen_size.y - HALF_SIZE)
	
	if(Input.is_action_just_pressed("dash")):
		if(!is_dashing and direction!=Vector2.ZERO):
			start_dash()	
	if is_dashing:
		velocity=dash_direction*dash_speed
	else:velocity=direction*speed
	move_and_slide()
	position.x = clamp(position.x, HALF_SIZE, screen_size.x - HALF_SIZE)
	position.y = clamp(position.y, HALF_SIZE, screen_size.y - HALF_SIZE)
			
		

func start_dash():
	is_dashing=true
	dash_direction=direction
	$DashTimer.start()
	
	
	

func _on_dash_timer_timeout() -> void:
	is_dashing=false
