extends Sprite2D

# --- REFERÊNCIAS ---
@onready var audio_player = get_node_or_null("AudioStreamPlayer")
@onready var botao_audio = get_node_or_null("BotaoAudio")
@onready var botao_proxima = get_node_or_null("Proxima")
@onready var botao_anterior = get_node_or_null("Anterior")

# --- NOVAS REFERÊNCIAS DO MAPA ---
@onready var mapa_novo = get_node_or_null("MapaNovo")
@onready var botao_mapa = get_node_or_null("BotaoMapa")

# Trava para não clicar duas vezes na troca de página
var ja_clicou = false

func _ready():
	ja_clicou = false
	print("--- PÁGINA 2 INICIOU ---")
	
	# --- CONFIGURAÇÃO DO MAPA ---
	# Garante que o mapa novo começa escondido
	if mapa_novo:
		mapa_novo.visible = false
	
	# Conecta o botão do mapa
	if botao_mapa:
		if not botao_mapa.pressed.is_connected(_on_botao_mapa_pressed):
			botao_mapa.pressed.connect(_on_botao_mapa_pressed)
	
	# --- CONFIGURAÇÃO DE ÁUDIO E NAVEGAÇÃO (MANTIDA) ---
	if audio_player: 
		audio_player.stop()
	
	if botao_audio:
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)

	if botao_proxima and not botao_proxima.pressed.is_connected(_ir_proxima):
		botao_proxima.pressed.connect(_ir_proxima)
		
	if botao_anterior and not botao_anterior.pressed.is_connected(_ir_anterior):
		botao_anterior.pressed.connect(_ir_anterior)

# --- NOVA FUNÇÃO DO MAPA ---
func _on_botao_mapa_pressed():
	print("Mapa clicado! Revelando novo mapa...")
	if mapa_novo:
		mapa_novo.visible = true
	
	# Opcional: Esconde o botão após clicar para não clicar de novo
	if botao_mapa:
		botao_mapa.visible = false

# --- FUNÇÃO DO ÁUDIO (MANTIDA) ---
func _on_audio_toggle():
	if not audio_player: return
	
	if audio_player.playing:
		audio_player.stop()
		if botao_audio: botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
		print("Áudio desligado")
	else:
		audio_player.play()
		if botao_audio: botao_audio.modulate = Color(1, 1, 1, 1)
		print("Áudio ligado")

# --- NAVEGAÇÃO (MANTIDA) ---
func _ir_proxima():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	call_deferred("_trocar_cena", "res://CvPagina_3.tscn") 

func _ir_anterior():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	call_deferred("_trocar_cena", "res://robertnode_2d.tscn")

func _trocar_cena(caminho):
	if is_inside_tree():
		get_tree().change_scene_to_file(caminho)
