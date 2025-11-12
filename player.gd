extends Area2D

@export var speed = 100
var screen_size
signal pontua2

func _ready() -> void:
	screen_size = get_viewport_rect().size



func _process(delta):
	var velocity = Vector2()
	if Input.is_action_pressed("desce"):
		velocity.y += 1	
		$AnimatedSprite2D.animation = "baixo"
	if Input.is_action_pressed("sobe"):
		velocity.y -= 1	
		$AnimatedSprite2D.animation = "cima"
	if Input.is_action_pressed("esquerda"):
		velocity.x -= 1	
		$AnimatedSprite2D.animation = "esquerda"
	if Input.is_action_pressed("direita"):
		velocity.x += 1	
		$AnimatedSprite2D.animation = "direita"
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	position += velocity * delta
	
	position.y = clamp(position.y,0, screen_size.y)
	position.x = clamp(position.x,0, screen_size.x)
	

	


func _on_body_entered(body: Node2D) -> void:
	if body.name == "ganha":
		emit_signal("pontua")
		print("ganhou")
	else:
		$AudioStreamPlayer2D.play()
	position.x = 57w
	position.y = 692
		
