extends Node2D

# Variável para evitar clique duplo na mudança de página
var ja_clicou = false

func _ready():
	# Garante que o vídeo comece parado ao carregar a página
	$VideoStreamPlayer.stop()

# --- FUNÇÕES DE VÍDEO ---

func _on_play_pressed():
	print("Botão PLAY pressionado!") # Vai aparecer na aba Saída
	
	# Inicia o vídeo
	$VideoStreamPlayer.play()
	# Torna visível caso esteja escondido
	$VideoStreamPlayer.visible = true 

func _on_stop_pressed():
	print("Botão STOP pressionado!") # Vai aparecer na aba Saída
	
	# Para o vídeo e volta ao início
	$VideoStreamPlayer.stop()

# --- NAVEGAÇÃO ---

func _on_proxima_pressed():
	if ja_clicou: return
	ja_clicou = true
	
	# Para o vídeo antes de mudar de página
	$VideoStreamPlayer.stop()
	get_tree().change_scene_to_file("res://CvFpagina_6.tscn")

func _on_anterior_pressed():
	if ja_clicou: return
	ja_clicou = true
	
	# Para o vídeo antes de mudar de página
	$VideoStreamPlayer.stop()
	get_tree().change_scene_to_file("res://CvFpagina_4.tscn")

# --- ÁUDIO (Narração) ---

func _on_botao_audio_pressed():
	if $AudioStreamPlayer.playing:
		$AudioStreamPlayer.stop()
	else:
		$AudioStreamPlayer.play()
