extends BossBarrier

@export var bridge: TileMapLayer;
@export var colider: CollisionShape2D;

func activate() -> void:
	bridge.collision_enabled = false
	colider.set_deferred("disabled", false);
	create_tween().tween_property(bridge, "modulate:a", 0.0, 0.6)
	
func deactivate() -> void:
	bridge.collision_enabled = true
	colider.set_deferred("disabled", true);
	create_tween().tween_property(bridge, "modulate:a", 1, 0.6)
