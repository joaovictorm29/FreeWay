extends Node

var cena_carros = preload("res://Cenas/carros.tscn")
var pistas_rapidas_y = [104, 488]
var pistas_rapidas_invert = [272]
var pistas_lentas_y = [160, 324, 384, 544]
var pistas_lentas_invert = [216, 438, 600]
var score = 0

func _ready() -> void:
	$HUD/Placar.text = str(score)
	$HUD/Mensagem.hide()
	$HUD/Button.hide() 
	$AudioTema.play()
	randomize()




func _on_timer_carros_rapidos_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_rapidas_y[randi_range(0,pistas_rapidas_y.size()-1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(640.0,650.0), 0))
	carro.set_linear_damp(0.0)


func _on_timer_carros_lentos_timeout():
	var carro = cena_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_lentas_y[randi_range(0,pistas_lentas_y.size()-1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(390.0,400.0), 0))
	carro.set_linear_damp(0.0)


func _on_player_pontua():
	if score <= 10:
		score += 1
		$HUD/Placar.text = str(score)
		$AudioPonto.play()
	if score == 10:
		$HUD/Mensagem.show()
		$HUD/Button.show()
		$TimerCarrosLentos.stop()
		$TimerCarrosRapidos.stop()
		$AudioVitoria.play()
		$Player.speed = 0

func _on_hud_restart() -> void:
	get_tree().reload_current_scene()


func _on_timer_carros_lentos_dir_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	carro.scale = Vector2(-1, 1)
	var pista_y = pistas_lentas_invert[randi_range(0,pistas_lentas_invert.size()-1)]
	carro.position = Vector2(get_viewport().size.x +10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(-400.0,-390.0), 0))
	carro.set_linear_damp(0.0)


func _on_timer_carros_rapidos_dir_timeout() -> void:
	var carro = cena_carros.instantiate()
	add_child(carro)
	carro.scale = Vector2(-1, 1)
	var pista_y = pistas_rapidas_invert[randi_range(0,pistas_rapidas_invert.size()-1)]
	carro.position = Vector2(get_viewport().size.x +10, pista_y)
	carro.set_linear_velocity(Vector2(randf_range(-650.0,-640.0), 0))
	carro.set_linear_damp(0.0)
