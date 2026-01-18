extends CharacterBody2D

var carrier: Node2D = null

@export var offset: Vector2

func _ready():
	global_position = Vector2(100, 200)

func _physics_process(_delta):
	if carrier: #se hover algo dentro de carrier 
		global_position = carrier.global_position + offset # pega a posiçao do carrier e + o parametro do offset , essa vai ser a posicao da caixa
