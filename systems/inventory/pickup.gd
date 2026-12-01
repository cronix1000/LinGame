extends Node2D

var item_id = -1;
@export var inventory: Inventory;
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _unhandled_input(event: InputEvent) -> void:
	if item_id == -1:
		return;
	if(event.is_action_pressed("pickup")):
		inventory.add_item(item_id)



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Item:
		body as Item
		item_id = body.item_id;
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	item_id = -1
