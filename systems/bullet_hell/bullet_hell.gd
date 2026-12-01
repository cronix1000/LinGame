extends Node2D
class_name BulletHell

@export var bullet_scene: PackedScene;
@export var fire_interval := 0.12
@export var bullet_speed := 110;
@export var arms := 3;
@export var spin_step_deg := 18;

var _active = false
var _timer = 0.0;
var _angle = 0.0

func start_spiral() -> void:
	_active = true
	_timer = 0.0

func stop() -> void:
	_active = false
	
func _process(delta: float) -> void:
	if not _active or not bullet_scene:
		return;
	_timer -= delta;
	if(_timer <= 0.0):
		_timer = fire_interval;
		for i in arms:
			var a = _angle + (TAU / arms) * i;
			var b := bullet_scene.instantiate()
			get_tree().current_scene.add_child(b)
			b.shoot(global_position, Vector2.RIGHT.rotated(a), bullet_speed)
		_angle += deg_to_rad(spin_step_deg)
			
