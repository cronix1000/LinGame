extends Node2D

var projectile_scene: PackedScene = preload("res://systems/shooter/projectile.tscn"); 
var direction: Vector2;

var has_sling: bool;

@export var bullet_scene: PackedScene
@export var min_throw_speed: float = 50.0
@export var max_throw_speed: float = 150.0
@export var max_charge_time: float = 1.5
@export var min_arc_lift: float = 80.0
@export var max_arc_lift: float = 200.0

@export var min_arrow_scale: Vector2 = Vector2(0.4, 0.4)
@export var max_arrow_scale: Vector2 = Vector2(1.5, 1.5)


@onready var sling_pivot: Node2D = $SlingPivot
@onready var aim_arrow: Sprite2D = $SlingPivot/AimArrow
@onready var muzzle: Marker2D = $SlingPivot/Muzzle
@onready var arm: Sprite2D = $SlingPivot/Arm
@onready var sling : Sprite2D = $SlingPivot/Sling

var is_charging: bool = false
var current_charge_time: float = 0.0

func _ready() ->void :
	sling_pivot.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("click")):
		_start_charge();
	if(event.is_action_released("click")):
		_release_charge();

func _process(delta: float) -> void:
	if not is_charging:
		return;
	sling_pivot.look_at(get_global_mouse_position())
	
	current_charge_time = minf(current_charge_time+delta, max_charge_time);
	var charge_ratio := current_charge_time/max_charge_time;
	aim_arrow.scale = min_arrow_scale.lerp(max_arrow_scale, charge_ratio)
	#if()
	
func _start_charge() -> void:
	is_charging = true;
	current_charge_time = 0.0;
	
	sling_pivot.visible = true;
	sling.visible = has_sling;
	arm.visible = !has_sling;
	
	aim_arrow.visible = true;
	aim_arrow.scale = min_arrow_scale;
	sling_pivot.look_at(get_global_mouse_position())

func _release_charge() -> void:
	var charge_ratio := current_charge_time/max_charge_time;
	shoot(charge_ratio);
	
	is_charging = false;
	current_charge_time = 0.0;
	sling_pivot.visible = false;
	
func shoot(charge_ratio: float) -> void:
	if not projectile_scene:
		return
	var projectile: Projectile = projectile_scene.instantiate();
	get_tree().current_scene.add_child(projectile);
	
	var aim_dir = (get_global_mouse_position() - muzzle.global_position).normalized();
	var speed = lerpf(min_throw_speed, max_throw_speed, charge_ratio);
	var lift = lerpf(min_arc_lift, max_arc_lift, charge_ratio);
	
	if has_sling:
		speed *= 1.4
	
	projectile.shoot(muzzle.global_position,aim_dir, speed);
