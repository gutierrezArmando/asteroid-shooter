extends Node

var score = 0
var is_game_over = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_game_over and Input.is_action_just_pressed("shoot"):
		get_tree().reload_current_scene()
		restart_game()
		
func restart_game():
	is_game_over = false
	score = 0
		

func addScore(points):
	if not is_game_over:
		score+=points

func set_is_game_over(value):
	is_game_over = value;
