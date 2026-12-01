extends Node2D

@export var boss_health: Health
@onready var health_bars: Node2D = $Healthy

func _ready() -> void:
	if boss_health == null and get_parent():
		boss_health = get_parent().get_node_or_null("Health") as Health
		if boss_health == null and get_parent().get_parent():
			boss_health = get_parent().get_parent().get_node_or_null("Health") as Health
	if boss_health:
		boss_health.health_changed.connect(_on_health_changed)
		_on_health_changed(boss_health.health, boss_health.max_health)

func _on_health_changed(current: int, max_hp: int) -> void:
	var children := health_bars.get_children()
	var total_bars := children.size()
	var filled_bars := int(ceil((float(current) / float(max_hp)) * total_bars)) if max_hp > 0 else 0
	for i in range(total_bars):
		children[i].visible = i < filled_bars
