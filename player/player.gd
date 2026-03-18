extends CharacterBody2D

const RIGHT : int = 1
const LEFT : int = -1

@export var speed : int = 4
var game_started : bool = false
		
		
func _input(event):                         #game_started no es true
	if event.is_action_pressed("iniciar") && not game_started:
		game_started = true
		
func _physics_process(delta):
	if game_started == true:
		if Input.is_action_pressed("mover_derecha"):
			var mouvement : Vector2 = Vector2(speed,0)
			move_and_collide(mouvement)
			
		if Input.is_action_pressed("mover_izquierda"):
			var mouvement : Vector2 = Vector2(-speed,0)
			move_and_collide(mouvement)
