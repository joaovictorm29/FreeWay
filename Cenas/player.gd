extends Area2D

signal pontua
var speed = 150
var screen_size: Vector2
var initial_position: Vector2 = Vector2(640, 690)

func _ready():
	screen_size = get_viewport_rect().size
	position = initial_position

func _process(delta: float):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 1
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1

	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 1

	if velocity != Vector2.ZERO:
		velocity = velocity.normalized() * speed
	
	position += velocity * delta
	position.x = clamp(position.x, 0.0, screen_size.x)
	position.y = clamp(position.y, 0.0, screen_size.y)

	if velocity.y > 0:
		$Animacao.play("Baixo")
	elif velocity.y < 0:
		$Animacao.play("Cima")
	elif velocity.x > 0:
		$Animacao.play("Cima")
	elif velocity.x < 0:
		$Animacao.play("Cima")
	else:
		$Animacao.stop()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "LinhaChegada":
		emit_signal("pontua")
		position = initial_position
	else:
		$Audio.play()
		position = initial_position
