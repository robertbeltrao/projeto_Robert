extends Node2D

@onready var audio_player = $AudioStreamPlayer
@onready var botao_audio = $BotaoAudio
@onready var botao_iniciar = $BotaoIniciar 

# Trava de segurança
var ja_clicou = false

func _ready():
	# Reseta a trava
	ja_clicou = false
	
	# Começa mudo
	audio_player.stop()
	
	if botao_audio: 
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
		# Conecta com segurança
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)
			
	if botao_iniciar:
		# Conecta com segurança
		if not botao_iniciar.pressed.is_connected(_on_iniciar_pressed):
			botao_iniciar.pressed.connect(_on_iniciar_pressed)

func _on_audio_toggle():
	if audio_player.playing:
		audio_player.stop()
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
	else:
		audio_player.play()
		botao_audio.modulate = Color(1, 1, 1, 1)

func _on_iniciar_pressed():
	# Se já clicou, para tudo (evita o erro)
	if ja_clicou: return
	ja_clicou = true
	
	print("Botão iniciar pressionado.")
	audio_player.stop()
	
	# Agenda a troca de cena para o próximo frame seguro
	call_deferred("_trocar_cena_segura")

func _trocar_cena_segura():
	# Verifica se o jogo ainda está rodando antes de tentar mudar
	if not is_inside_tree() or get_tree() == null:
		return

	print("Mudando de cena agora!")
	# ATENÇÃO: Renomeie seu arquivo para "CvPagina_2.tscn" (sem acento)
	get_tree().change_scene_to_file("res://CvPagina_2.tscn")
