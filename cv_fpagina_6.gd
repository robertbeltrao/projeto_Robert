extends Sprite2D

# --- REFERÊNCIAS ---
@onready var audio_player = get_node_or_null("AudioStreamPlayer")
@onready var botao_audio = get_node_or_null("BotaoAudio")
@onready var botao_proxima = get_node_or_null("Proxima")
@onready var botao_anterior = get_node_or_null("Anterior")

var ja_clicou = false

func _ready():
	ja_clicou = false
	print("--- PÁGINA 6 INICIOU ---")
	
	if audio_player: audio_player.stop()
	
	if botao_audio:
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)

	if botao_proxima and not botao_proxima.pressed.is_connected(_ir_proxima):
		botao_proxima.pressed.connect(_ir_proxima)
		
	if botao_anterior and not botao_anterior.pressed.is_connected(_ir_anterior):
		botao_anterior.pressed.connect(_ir_anterior)

func _on_audio_toggle():
	if not audio_player: return
	if audio_player.playing:
		audio_player.stop()
		if botao_audio: botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
	else:
		audio_player.play()
		if botao_audio: botao_audio.modulate = Color(1, 1, 1, 1)

func _ir_proxima():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	
	# INDO PARA A PÁGINA 7
	# O call_deferred agenda a troca para o próximo momento seguro
	call_deferred("_trocar_cena", "res://CvFPagina_7.tscn") 

func _ir_anterior():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	
	# VOLTANDO PARA A PÁGINA 5
	call_deferred("_trocar_cena", "res://CvFpágina_5.tscn")

# --- FUNÇÃO DE TROCA SEGURA (CORRIGIDA) ---
func _trocar_cena(caminho):
	# Essa é a proteção que faltava:
	# Verifica se a árvore (tree) existe antes de chamar
	if not is_inside_tree() or get_tree() == null:
		print("Troca cancelada: A cena já foi fechada.")
		return

	var erro = get_tree().change_scene_to_file(caminho)
	
	if erro != OK:
		print("ERRO AO CARREGAR: " + caminho)
		print("Verifique se o nome do arquivo na pasta é EXATAMENTE igual ao escrito acima.")
