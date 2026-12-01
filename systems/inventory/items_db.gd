extends Node

@export var all_items: Array[ItemData]

var _items: Dictionary[int, ItemData] = {}

func _ready() -> void:
	for data in all_items:
		_items[data.id] = data

func get_item(id: int) -> ItemData:
	return _items[id]

func get_texture(id: int) -> Texture2D:
	return _items[id].texture
