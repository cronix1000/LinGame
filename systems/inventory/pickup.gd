extends Node2D

var item_id = -1;
var current_item = -1;
@export var inventory: Inventory;
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _unhandled_input(event: InputEvent) -> void:
	if item_id == -1:
		return;
	if(event.is_action_pressed("pickup")):
		inventory.add_item(item_id)
		current_item.queue_free()
		current_item = null
func _on_area_2d_area_entered(area: Area2D) -> void:
	var item := area.get_parent() as Item
	if item == null:
		return
	item_id = item.item_id
	current_item = item;
	#prompt.visible = true


func _on_area_2d_area_exited(area: Area2D) -> void:
	item_id = -1
	current_item = -1;
