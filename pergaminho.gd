extends RigidBody2D

@onready var botao = $Button
@onready var sprite_enrolado = $Sprite2D
@onready var pergaminho_aberto = $PergaminhoAberto

func _ready():
	# Estado inicial
	pergaminho_aberto.visible = false
	sprite_enrolado.visible = true
	
	# Conecta o clique do botão via código
	# Isso é muito mais seguro que fazer pelo editor
	if not botao.pressed.is_connected(_ao_clicar_botao):
		botao.pressed.connect(_ao_clicar_botao)

func _ao_clicar_botao():
	print("BOTÃO CLICADO! Abrindo pergaminho...")
	
	# Troca as imagens
	sprite_enrolado.visible = false
	pergaminho_aberto.visible = true
	
	# Esconde o botão para não ser clicado novamente
	botao.visible = false
	
	# Para a física de queda
	sleeping = true
	freeze = true
