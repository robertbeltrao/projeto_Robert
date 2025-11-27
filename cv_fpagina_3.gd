extends Sprite2D

@onready var audio_player = get_node_or_null("AudioStreamPlayer")
@onready var botao_audio = get_node_or_null("BotaoAudio")
@onready var botao_proxima = get_node_or_null("Proxima")
@onready var botao_anterior = get_node_or_null("Anterior")
@onready var mapa_novo = get_node_or_null("MapaNovo")
@onready var botao_mapa = get_node_or_null("BotaoMapa")

var ja_clicou = false

func _ready():
	ja_clicou = false
	print("--- SCRIPT NOVO CARREGADO! ---") # <--- ISSO TEM QUE APARECER NA SAÍDA
	
	if mapa_novo: mapa_novo.visible = false
	
	if botao_mapa:
		if not botao_mapa.pressed.is_connected(_on_botao_mapa_pressed):
			botao_mapa.pressed.connect(_on_botao_mapa_pressed)
	
	# Configurações de áudio/navegação
	if audio_player: audio_player.stop()
	if botao_audio:
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)
			
	if botao_proxima and not botao_proxima.pressed.is_connected(_ir_proxima):
		botao_proxima.pressed.connect(_ir_proxima)
	if botao_anterior and not botao_anterior.pressed.is_connected(_ir_anterior):
		botao_anterior.pressed.connect(_ir_anterior)

func _on_botao_mapa_pressed():
	print("Botão clicado! Revelando imagem...")
	if mapa_novo: mapa_novo.visible = true
	if botao_mapa: botao_mapa.visible = false

# --- FUNÇÕES DE ÁUDIO E NAVEGAÇÃO ---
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
	call_deferred("_trocar_cena", "res://CvPagina_4.tscn") # Confirme o nome da pág 4

func _ir_anterior():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	call_deferred("_trocar_cena", "res://CvPagina_2.tscn")

func _trocar_cena(caminho):
	if is_inside_tree():
		get_tree().change_scene_to_file(caminho)
