extends CharacterBody2D

@export var vel = 200

# atualizar coisas relacionadas a fisica a cada frame do jogo
func _physics_process(delta):
	velocity.x = 0
	
	if Input.is_action_pressed("ui_left"):
		velocity.x -= vel
	if Input.is_action_pressed("ui_right"):
		velocity.x += vel
	
	move_and_collide(velocity * delta)
