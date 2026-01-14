extends CharacterBody2D


var started = false
var vel_inicial = 500
var incrementa_vel = 1.02
var angulo = [-250, 250]
var pongs = 0

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Start") and started == false:
		start_game()
		
	if started:
		var colisao = move_and_collide(velocity * delta)
		if colisao != null:
			velocity = velocity.bounce(colisao.get_normal())
			if colisao.get_collider().name == "parede_cima":
				pongs += 1
				velocity	 *= incrementa_vel
		
	
func start_game():
	started = true
	velocity.y = vel_inicial
	velocity.x = angulo.pick_random()
