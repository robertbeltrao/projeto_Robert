extends Sprite2D

# --- REFERÊNCIAS ---
@onready var audio_player = get_node_or_null("AudioStreamPlayer")
@onready var botao_audio = get_node_or_null("BotaoAudio")
@onready var botao_proxima = get_node_or_null("Proxima")
@onready var botao_anterior = get_node_or_null("Anterior")

var ja_clicou = false

func _ready():
	ja_clicou = false
	print("--- PÁGINA 7 INICIOU ---")
	
	# 1. Começa mudo
	if audio_player: audio_player.stop()
	
	# 2. Configura botão de áudio
	if botao_audio:
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1) # Cinza
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)

	# 3. Conecta navegação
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
	

	call_deferred("_trocar_cena", "res://CvFcontracapa.tscn") 

func _ir_anterior():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	
	
	call_deferred("_trocar_cena", "res://CvFpágina_6.tscn")

func _trocar_cena(caminho):
	if is_inside_tree():
		get_tree().change_scene_to_file(caminho)
