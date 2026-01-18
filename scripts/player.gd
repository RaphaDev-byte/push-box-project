extends CharacterBody2D

@export var velocidade = 200
@export var fps = 60
@export var spawn_position: Vector2

var carried_box: Node2D = null

func _ready():
	Engine.max_fps = fps
	
	
	print("script ativo em:",name)
	global_position = spawn_position
	print($Area2D)

func move_player(_delta):
	var direction := Vector2.ZERO
	
	direction.x = Input.get_action_strength("direita") - Input.get_action_strength("esquerda");
	direction.y = Input.get_action_strength("baixo") - Input.get_action_strength("cima")
	
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	
	velocity = direction * velocidade
	
	move_and_slide()

func _physics_process(delta):
	move_player(delta)

func try_pick_box():
	#print("Area2D:", $Area2D)
	var bodies = $Area2D.get_overlapping_bodies()
	#print("bodies:", bodies)
	
	for body in bodies: #para cada item dentro de bodies(no caso dentro do array)
		if body.is_in_group("box") and body.carrier == null: #se o item tiver dentro de um grupo box e estiver vaziaa
			carried_box = body #o item sera armazenado dentro do carried_box
			body.carrier = self #vai acessar a caixa, acessar a variavel carrier e armazenar o player
			body.offset = body.global_position - global_position #a variavel offset guardara a diferenca da posicao da caixa do player
			carried_box.set_collision_layer_value(2,false)
			return

func drop_box():
	carried_box.set_collision_layer_value(2,true)
	carried_box.carrier = null
	carried_box = null

func _process(_delta):
	#if Input.is_action_pressed("interact"):
		#print("INTERACT FUNCIONANDO")
	if Input.is_action_just_pressed("interact"): #se apertar o interact e
		if carried_box: # a caixa estiver sendo carregada
			drop_box() # entao solta ela
		else: # senao 
			try_pick_box() # dispara a funcao que pega ela
