extends Node2D
class_name Health
@export var health: int = 4;
@export var max_health: int = 4
@export var invult_time:float = 1;
@export var inv_time_passed: float = 0.0;

var is_invulnerable:bool = false;

signal health_changed(current: int, max_hp: int);
signal invulnerable_changed(vulnerable: bool);
signal died;

func _process(delta: float) -> void:
	if(is_invulnerable):
		inv_time_passed += delta;
		if(inv_time_passed >=invult_time):
			inv_time_passed = 0;
			is_invulnerable = false;
			invulnerable_changed.emit(is_invulnerable)
		

func take_damage(amount: int):
	if(is_invulnerable):
		return;
	health = clamp(health - amount, 0, max_health);
	health_changed.emit(health, max_health);	
	is_invulnerable = true;
	invulnerable_changed.emit(is_invulnerable)
	if(health == 0):
		died.emit()
