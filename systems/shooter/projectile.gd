class_name Projectile
extends Area2D

var start_pos := Vector2.ZERO
var target_pos := Vector2.ZERO
var direction := Vector2.ZERO;
var velocity: Vector2 = Vector2.ZERO
var rotaion: Vector2 = Vector2.ZERO

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void :
	pass;


func _physics_process(delta: float) -> void:
	global_position += velocity * delta
	

	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func shoot(start_pos: Vector2, aim_dir: Vector2, speed:float) -> void:
	global_position = start_pos;
	velocity = aim_dir.normalized() * speed
	rotation = velocity.angle()


func _on_body_entered(body: Node2D) -> void:
	var hp = body.get_node_or_null("Health")
	if hp && hp.has_method("take_damage"):
		hp.take_damage(1);
	queue_free()
