extends Node2D
 
var bola
var label_pongs
var label_tutorial
var fim_de_jogo = false

func _ready():
	bola = $bola
	label_pongs  = $pongs
	label_tutorial = $tutorial

func _process(delta: float) -> void:
	if fim_de_jogo == true and Input.is_action_pressed("Start"):
		fim_de_jogo = false
		get_tree().reload_current_scene()
	
	if  bola.started == true and fim_de_jogo == false:
		label_tutorial.visible = false
		label_pongs.visible = true
		
	label_pongs.text = str(bola.pongs)	
	

func _on_buraco_body_entered(body: Node2D) -> void:
	fim_de_jogo = true
	label_tutorial.text = "Fim de Jogo!!\nPressione espaço para iniciar."
	label_tutorial.visible = true
