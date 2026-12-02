extends Control
class_name ItemUI

@onready var sprite = $ItemSprite
@onready var counter = $RichTextLabel

var item_id := -1   # -1 = slot is empty

func update_label(amount: int) -> void:
	counter.text = str(amount)

func update_sprite(texture: Texture2D) -> void:
	sprite.texture = texture

func clear() -> void:
	item_id = -1
	sprite.texture = null
	counter.text = ""
