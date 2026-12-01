extends Control

@export var player_health: Health
@onready var health_grid: HBoxContainer = $Good

func _ready() -> void:
	if player_health:
		player_health.health_changed.connect(_on_health_changed)
		_on_health_changed(player_health.health, player_health.max_health)

func _on_health_changed(current: int, max_hp: int) -> void:
	var children := health_grid.get_children()
	var total_bars := children.size()
	var filled_bars := int(ceil((float(current) / float(max_hp)) * total_bars)) if max_hp > 0 else 0
	for i in range(total_bars):
		children[i].modulate.a = 1.0 if i < filled_bars else 0.0
