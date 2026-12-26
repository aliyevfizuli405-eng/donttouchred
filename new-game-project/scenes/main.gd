extends Node2D
@export var enemy_scene: PackedScene
@export var coin_scene: PackedScene

const ENEMY_HALF_SIZE =15
const COIN_HALF_SIZE=10
var is_game_over:bool =false
var score:int =0
var min_enemy_speed: float = 100.0
var max_enemy_speed: float = 350.0

func _process(_delta):
	if(is_game_over and Input.is_action_just_pressed("Restart")):
		get_tree().reload_current_scene()
func game_over():
	if(is_game_over):
		return
	$Player.queue_free()
	$EnemyTimer.stop()
	$ScoreTimer.stop()
	$CollectibleTimer.stop()
	$DiffucultTimer.stop()
	is_game_over=true
	print("Game Over")
	
	
func spawn_enemy():
	var enemy=enemy_scene.instantiate()
	var screen_size=get_viewport_rect().size
	var spawn_x=screen_size.x+ENEMY_HALF_SIZE
	var spawn_y=randf_range(ENEMY_HALF_SIZE,screen_size.y-ENEMY_HALF_SIZE)
	enemy.position=Vector2(spawn_x,spawn_y)
	enemy.min_speed=min_enemy_speed
	enemy.max_speed=max_enemy_speed
	add_child(enemy)
	enemy.player_hit.connect(game_over)
	
func spawn_coin():
	var coin=coin_scene.instantiate()
	var screen_size=get_viewport_rect().size
	var spawn_coin_x = randf_range(COIN_HALF_SIZE, screen_size.x - COIN_HALF_SIZE)
	var spawn_coin_y = randf_range(COIN_HALF_SIZE, screen_size.y - COIN_HALF_SIZE)
	coin.position=Vector2(spawn_coin_x,spawn_coin_y)
	add_child((coin))
	coin.collected.connect(add_score)
	
func _on_enemy_timer_timeout() -> void:
	spawn_enemy()


func _on_score_timer_timeout():
	score+=1
	print("Final Score: ",score)


func _on_collectible_timer_timeout() -> void:
	spawn_coin()
	
func add_score(points:int):
	score+=points
	print("Score: ", score)


func _on_diffucult_timer_timeout():
	min_enemy_speed += 20
	max_enemy_speed += 20
	$EnemyTimer.wait_time = max(0.3, $EnemyTimer.wait_time - 0.1)
	
