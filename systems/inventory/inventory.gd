extends Node2D
class_name Inventory

var items: Dictionary[int, int]
signal item_added(item_id:int)
signal item_removed(item_id:int)

func add_item(item_id)->void:
	items[item_id] = items.get(item_id, 0) + 1
	item_added.emit(item_id)

func remove_item(item_id)->void:
	items[item_id] = items.get(item_id, 0) - 1
	if(items[item_id <= 0]):
		items.erase(item_id)
	item_removed.emit(item_id)
	
	
func get_count(item_id:int)->int:
	return items.get(item_id, 0)
	
func has_item(item_id:int, amount:int = 1)->bool:
	return items.get(item_id, 0) >= amount
