extends Node2D
class_name Item

@export var item_id:int = 0;
@onready var sprite: Sprite2D = $Sprite2D
@onready var area: Area2D = $Area2D


func launch(from_pos: Vector2, to_pos: Vector2, height: float, duration: float) -> void:
	global_position = from_pos;
	area.set_deferred("monitoring", false)
	area.set_deferred("monitorable", false)
	var tw := create_tween()
	tw.tween_method(func(t: float):  
		global_position = from_pos.lerp(to_pos, t)
		sprite.position.y = -height * sin(t * PI)
	, 0.0, 1.0, duration)
	tw.tween_callback(func(): 
		sprite.position.y = 0.0
		area.set_deferred("monitoring", true)
		area.set_deferred("monitorable", true))
