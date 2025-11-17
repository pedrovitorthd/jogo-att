extends Node2D

var vidas


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	vidas = 3
	$CanvasLayer/Label.text = str(vidas) + " vidas"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_jogador_jogador_caiu() -> void:
	vidas = vidas - 1
	$CanvasLayer/Label.text = str(vidas) + " vidas"
	$Jogador.position = Vector2(50, 100)
	if vidas == 0:
		game_over()
		
func game_over():
	$Jogador.queue_free()
	$CanvasLayer/Label.text = "GAME OVER"
	get_tree().change_scene_to_file("res://menu.tscn")

	
