extends RigidBody2D

var game_started : bool = false

@onready var break_s : AudioStreamPlayer2D = get_node("break")
@onready var hit_s : AudioStreamPlayer2D = get_node("hit")
@onready var lose_s : AudioStreamPlayer2D = get_node("lose")
@onready var start_s : AudioStreamPlayer2D = get_node("start")
@onready var win_s : AudioStreamPlayer2D = get_node("win")

const	SPEED_X = 50
const	SPEED_Y = -300

func _input(event):                         #game_started no es true
	if event.is_action_pressed("iniciar") && not game_started:
		linear_velocity = Vector2(SPEED_X,SPEED_Y)
		game_started = true
		start_s.play()

func _physics_process(delta):
	for body in get_colliding_bodies():
		#Choca con los bloques
		if body.is_in_group("gr_blocks"):
			body.queue_free()
			break_s.play()
			#Si no quedan más bloques has ganado
			if body.get_parent().get_child_count() == 1:
				print("Ganas")
				queue_free()
				win_s.play()
		#Si chocas con el borde de abajo has perdido, y ponemos el 
		#escenario de replay para poder volver ha jugar o salir
		elif body.get_name() == "border_bot":
			print("PIERDES")
			lose_s.play()
			await lose_s.finished
			queue_free()
			var replay_scn = load("res://title/replay.tscn")
			get_parent().add_child(replay_scn.instantiate())
			get_tree().paused = true
		else: 
			#Cuando choca con otro objeto que no se los 
			#anteriores, es decir, la plataforma y los bordes 
			#de los lados y arriba
			hit_s.play()
