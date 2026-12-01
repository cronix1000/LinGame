extends Control
class_name ItemUI

@onready var sprite = $ItemSprite
@onready var counter = $RichTextLabel

func update_label(amount: int = 1) -> void:
	counter = amount;
func update_sprite(sprite_string: Texture2D) -> void:
	sprite.texture = sprite_string
