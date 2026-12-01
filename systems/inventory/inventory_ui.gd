extends Control

@export var inventory: Inventory;
@export var item_ui_scene: PackedScene        # drag item_ui.tscn here

@onready var grid: HBoxContainer = %SlotGrid # or GridContainer / VBoxContainer

var _slots: Dictionary[int, Control] = {}

func _ready() -> void:
	if inventory:
		inventory.item_added.connect(_on_item_added)
		inventory.item_removed.connect(_on_item_removed)		
		
func _on_item_added(item_id: int) -> void:
	var count := inventory.get_count(item_id)
	if(_slots.has(item_id)):
		_slots[item_id].update_label(count)
		return;
	var slot := item_ui_scene.instantiate()
	grid.add_child(slot)
	slot.update_sprite(ItemDB.get_texture(item_id))
	slot.update_label(count)
	_slots[item_id] = slot

func _on_item_removed(item_id: int) -> void:
	var count := inventory.get_count(item_id)
	if(count <= 0):
		if(_slots.has(item_id)):
			_slots.erase(item_id)
			return;
		print("Removed Item that wasnt there");
	var slot := _slots[item_id]
	slot.update_label(count)
