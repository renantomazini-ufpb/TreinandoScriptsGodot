extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var nomes_animacoes: PackedStringArray = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.animation = nomes_animacoes[randi() % nomes_animacoes.size()]
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free() #para deletar
