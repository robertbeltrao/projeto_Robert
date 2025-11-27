extends Sprite2D

@onready var audio_player = get_node_or_null("AudioStreamPlayer")
@onready var botao_audio = get_node_or_null("BotaoAudio")
@onready var botao_anterior = get_node_or_null("Anterior")
@onready var botao_inicio = get_node_or_null("BotaoInicio")

var ja_clicou = false

func _ready():
	ja_clicou = false
	print("--- CONTRACAPA INICIOU ---")
	

	if audio_player: 
		audio_player.stop() 
	

	if botao_audio:
		botao_audio.modulate = Color(0.5, 0.5, 0.5, 1) 
		if not botao_audio.pressed.is_connected(_on_audio_toggle):
			botao_audio.pressed.connect(_on_audio_toggle)


	if botao_anterior and not botao_anterior.pressed.is_connected(_ir_anterior):
		botao_anterior.pressed.connect(_ir_anterior)
		
	if botao_inicio and not botao_inicio.pressed.is_connected(_ir_inicio):
		botao_inicio.pressed.connect(_ir_inicio)


func _on_audio_toggle():
	if not audio_player: return
	
	if audio_player.playing:
		
		audio_player.stop()
		if botao_audio: botao_audio.modulate = Color(0.5, 0.5, 0.5, 1)
	else:
		
		audio_player.play()
		if botao_audio: botao_audio.modulate = Color(1, 1, 1, 1)


func _ir_anterior():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	
	
	call_deferred("_trocar_cena", "res://CvPagina_7.tscn")

func _ir_inicio():
	if ja_clicou: return
	ja_clicou = true
	if audio_player: audio_player.stop()
	
	
	call_deferred("_trocar_cena", "res://robertnode_2d.tscn")

func _trocar_cena(caminho):
	if not is_inside_tree() or get_tree() == null: return
	get_tree().change_scene_to_file(caminho)
