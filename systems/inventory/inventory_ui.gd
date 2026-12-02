extends Control

@export var inventory: Inventory;
@export var item_ui_scene: PackedScene        # drag item_ui.tscn here

@onready var grid: HBoxContainer = $NinePatchRect/SlotGrid # or GridContainer / VBoxContainer
@onready var _all_slots: Array = grid.get_children()

var _slots: Dictionary[int, Control] = {}

func _ready() -> void:
	for slot in _all_slots:
		slot.clear()          # wipes the placeholder rock/"10" saved in item_ui.tscn
	if inventory:
		inventory.item_added.connect(_on_item_added)
		inventory.item_removed.connect(_on_item_removed)		
		
func _on_item_added(item_id: int) -> void:
	if(_slots.has(item_id)):
		_slots[item_id].update_label(inventory.get_count(item_id))
		return;
	for slot in _all_slots:    # find the first empty slot
		if slot.item_id == -1:
			slot.item_id = item_id
			slot.update_sprite(ItemDB.get_texture(item_id))
			slot.update_label(inventory.get_count(item_id))
			_slots[item_id] = slot
			return
	print("Inventory UI full — no free slot for item %d" % item_id)


func _on_item_removed(item_id: int) -> void:
	var count := inventory.get_count(item_id)
	if(count <= 0):
		if(_slots.has(item_id)):
			_slots[item_id].clear()
			_slots.erase(item_id)
			return;
		print("Removed Item that wasnt there");
	
