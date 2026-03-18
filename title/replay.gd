extends Node2D


func _on_replay_but_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://world.tscn")

func _on_quit_but_pressed():
	get_tree().quit()
