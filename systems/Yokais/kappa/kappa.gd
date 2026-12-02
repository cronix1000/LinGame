extends BossBase
## Kappa that the player can push around. Shoving it sloshes water out of
## the bowl on its head; floating in a "water"-group Area2D refills it.

enum Phase { IDLE, CHASE, TO_WATER, WATER_ATTACK, TO_LAND, DEAD }
var phase := Phase.IDLE

@onready var collider := $CollisionShape2D

@export var water_markers_parent: Node2D;
@export var rock_markers_parent: Node2D;
@export var rock_item_scene: PackedScene;
@export var water_attack_duration:= 4;
@export var rocks_per_jump := 4;
@export var time_before_self_jump_total  := 5;


@onready var health:Health = $Health;
@onready var bullet_hell:BulletHell = $BulletHell;

var _jump_timer := 0.0;
var _water_timer := 0.0
var _water_spots: Array[Marker2D] = [] 
var _rock_spots: Array[Marker2D] = []

signal water_changed(level: float)  
signal emptied                      

@export var max_push_speed := 90.0
@export var shove_fade := 4.0  # higher = a shove dies out sooner
@export var drain_per_second := 0.15  # tank lost while being shoved (full -> empty in ~7 s)
@export var refill_per_second := 0.4  # tank gained while in the lake (~2.5 s to full)
@export var windup_time := 0.5;
@export_group("Leap")
## How high the sprites ride during the hop (purely visual; the body stays on the ground).
@export var jump_height: float = 24.0
## Seconds spent rising to the apex (short = snappy hop up).
@export var jump_up_time: float = 0.3
## Seconds spent falling back down (long = slow drift down).
@export var jump_down_time: float = 0.6
## Distance kept between the landing spot and the player. Closer than
## this, the kappa just hops in place.
@export var land_offset: float = 24.0
## Seconds to wait on the ground between leaps.
@export var leap_cooldown: float = 1.0
## Curve/easing of the rise and fall, tweakable in the inspector.
@export var up_trans: Tween.TransitionType = Tween.TRANS_QUAD
@export var up_ease: Tween.EaseType = Tween.EASE_OUT
@export var down_trans: Tween.TransitionType = Tween.TRANS_SINE
@export var down_ease: Tween.EaseType = Tween.EASE_IN_OUT

var start_pos := Vector2.ZERO
var target_pos := Vector2.ZERO
var is_leaping := false
var _leap_cooldown_left := 0.0
var _leap_tween: Tween



var water_level := 1.0
var _shove := Vector2.ZERO

@onready var _visuals: Node2D = $Visuals
@onready var bowl_water: Polygon2D = $Visuals/BowlWater
@onready var water_sensor: Area2D = $WaterSensor

const LARGE_SPLASH := preload("res://systems/Yokais/kappa/LargeSplash.tscn")
const SMALL_SPLASH := preload("res://systems/Yokais/kappa/SmallSpash.tscn")

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if phase == Phase.WATER_ATTACK:
		_water_timer -= delta;
		if _water_timer <= 0: 
			bullet_hell.stop()
			_jump_out_of_water()
	if phase == Phase.CHASE and not is_leaping:
		_jump_timer += delta;
		if _jump_timer >= time_before_self_jump_total:
			_jump_timer = 0.0;
			_dive_to_water()
	else:
		_jump_timer = 0.0
		
func _dive_to_water() -> void:
	phase = Phase.TO_WATER
	leap_to(_water_spots.pick_random().global_position, _on_landed_on_water)
func _ready() -> void:
	super._ready()
	if(water_markers_parent):
		for child in water_markers_parent.get_children():
			if child is Marker2D:
				_water_spots.append(child);
	if(rock_markers_parent):
		for child in rock_markers_parent.get_children():
			if child is Marker2D:
				_rock_spots.append(child);
	health.health_changed.connect(_on_hurt)
	health.died.connect(_on_died)	

func _fight_started() -> void:
	state = State.CHASE;
	phase = Phase.CHASE;

func _set_level(value: float) -> void:
	var new_level := clampf(value, 0.0, 1.0)
	if is_equal_approx(new_level, water_level):
		return
	water_level = new_level
	water_changed.emit(water_level)
	if water_level <= 0.0:
		emptied.emit()

func _in_water() -> bool:
	for area in water_sensor.get_overlapping_areas():
		if area.is_in_group("water"):
			return true
	return false

func _idle(_delta: float) -> void:
	pass;
	
func _attack(_delta: float) -> void:
	pass;
	
func _chase(delta: float) -> void:
	if is_leaping:
		return
	if phase != Phase.CHASE:
		return
	## Wait out the cooldown, then hop at the player again
	_leap_cooldown_left -= delta
	if _leap_cooldown_left > 0.0:
		return
	var position := player.global_position
	leap_to(position)

func leap_to(destination: Vector2, on_land: Callable = Callable()) -> void:
	if _leap_tween and _leap_tween.is_running():
		_leap_tween.kill()
		
	
	start_pos = global_position
	target_pos = destination
	is_leaping = true
	## Rise fast (ease out off the ground), hang at the apex, settle down slowly
	
	_leap_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	#_leap_tween.tween_callback(_play_windup)
	_leap_tween.tween_interval(windup_time)   # the 1-second pause
	_leap_tween.tween_callback(_splash.bind(false))
	_leap_tween.tween_method(_leap_step, 0.0, 0.5, jump_up_time) \
		.set_trans(up_trans).set_ease(up_ease)
	_leap_tween.tween_method(_leap_step, 0.5, 1.0, jump_down_time) \
		.set_trans(down_trans).set_ease(down_ease)
	_leap_tween.tween_callback(func(): 
		_finish_leap() 
		if on_land.is_valid(): 
			on_land.call())

## Slides the body from start_pos to target_pos while the sprites ride a sine
## height arc, so the hop reads as a leap towards the player (the game is
## top-down, so world-space -Y would just drift it up the screen). Feeds the
## motion through velocity so move_and_slide() still collides mid-leap.
func _leap_step(t: float) -> void:
	velocity = (start_pos.lerp(target_pos, t) - global_position) / get_physics_process_delta_time()
	_visuals.position.y = -jump_height * sin(t * PI)

func _finish_leap() -> void:
	is_leaping = false
	velocity = Vector2.ZERO
	_visuals.position.y = 0.0
	_leap_cooldown_left = leap_cooldown
	
func _splash(big: bool) -> void:
	var fx: AnimatedSprite2D = (LARGE_SPLASH if big else SMALL_SPLASH).instantiate()
	fx.global_position = global_position
	get_parent().add_child(fx)   # world, not self — splash survives the kappa moving/dying

func _on_hurt(_current: int, _max_hp: int) -> void:
	if phase != Phase.CHASE:
		return
	if _current <= 0:
		return
	phase = Phase.TO_WATER;
	var spot: Marker2D = _water_spots.pick_random()
	leap_to(spot.global_position, _on_landed_on_water)
	_jump_timer = 0;
	
func _on_landed_on_water()-> void:
	_splash(true);
	phase = Phase.WATER_ATTACK;
	_water_timer = water_attack_duration;
	bullet_hell.start_spiral();
	collider.set_deferred("disabled", true)

func _jump_out_of_water():
	var position := global_position;
	var target := player.global_position;
	
	_splash(true)
	_fling_rocks(position, target)
	leap_to(target, func(): 
		_splash(false)
	)
	phase = Phase.CHASE
	collider.set_deferred("disabled", false)
func _on_died():
	phase = Phase.DEAD
	state = State.IDLE
	bullet_hell.stop()
	if _leap_tween and _leap_tween.is_running(): _leap_tween.kill()
	is_leaping = false;
	velocity = Vector2.ZERO
	boss_fight_ended.emit()

func _fling_rocks(start_pos:Vector2, target_pos:Vector2)->void:
	if _rock_spots.is_empty(): return
	for i in rocks_per_jump:
		var rock: Item = rock_item_scene.instantiate()	
		get_tree().current_scene.add_child(rock)
		var land = _rock_spots.pick_random().global_position + Vector2(randf_range(-16, 16), randf_range(-16, 16))	
		rock.launch(start_pos, land, randf_range(24, 40), randf_range(0.45, 0.8))
	return;
