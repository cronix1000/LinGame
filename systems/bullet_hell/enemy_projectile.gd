extends Area2D

@export var damage = 1;
@export var spin_speed := 10;
@export var timer_total := 3

var timer := 0.0
var velocity = Vector2.ZERO

@onready var sprite : Sprite2D = $Sprite2D

func shoot(start_pos: Vector2, dir: Vector2, speed: float) -> void:
	global_position = start_pos
	velocity = dir.normalized() * speed

func _physics_process(delta: float) -> void:
	global_position += velocity * delta
	sprite.rotation += spin_speed * delta
	timer += delta
	if(timer >= timer_total):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	var hp := body.get_node_or_null("Health") as Health
	if hp:
		hp.take_damage(damage)
	queue_free()
	
